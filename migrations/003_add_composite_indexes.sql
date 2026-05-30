-- Migration: Replace single-column is_public indexes with composite indexes
-- Date: 2026-05-30
-- Description: Optimizes guest-mode query performance by creating composite indexes
--   that cover WHERE, JOIN, and ORDER BY clauses in a single index scan.

-- Step 1: Drop the old single-column indexes (now redundant)
DROP INDEX IF EXISTS idx_groups_is_public;
DROP INDEX IF EXISTS idx_sites_is_public;

-- Step 2: Composite index for groups
-- Covers: SELECT * FROM groups WHERE is_public = ? ORDER BY order_num ASC
CREATE INDEX IF NOT EXISTS idx_groups_public_order ON groups(is_public, order_num);

-- Step 3: Composite index for sites
-- Covers: JOIN on group_id, WHERE is_public = ?, ORDER BY order_num ASC
CREATE INDEX IF NOT EXISTS idx_sites_group_public_order ON sites(group_id, is_public, order_num);
