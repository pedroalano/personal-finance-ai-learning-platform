-- AlterEnum: map free/pro -> FREE/PRO while preserving existing data
BEGIN;
CREATE TYPE "SubscriptionStatus_new" AS ENUM ('FREE', 'PRO');
ALTER TABLE "User" ALTER COLUMN "subscription_status" DROP DEFAULT;
ALTER TABLE "User" ALTER COLUMN "subscription_status" TYPE "SubscriptionStatus_new" USING (
  CASE "subscription_status"::text
    WHEN 'free' THEN 'FREE'
    WHEN 'pro' THEN 'PRO'
    ELSE "subscription_status"::text
  END::"SubscriptionStatus_new"
);
ALTER TYPE "SubscriptionStatus" RENAME TO "SubscriptionStatus_old";
ALTER TYPE "SubscriptionStatus_new" RENAME TO "SubscriptionStatus";
DROP TYPE "SubscriptionStatus_old";
ALTER TABLE "User" ALTER COLUMN "subscription_status" SET DEFAULT 'FREE';
COMMIT;

-- AlterTable User: add updated_at (default for backfill, then drop to match @updatedAt)
ALTER TABLE "User" ADD COLUMN "updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "User" ALTER COLUMN "updated_at" DROP DEFAULT;

-- AlterTable UserProfile: rename columns and add timestamps
ALTER TABLE "UserProfile" RENAME COLUMN "expenses" TO "monthly_expenses";
ALTER TABLE "UserProfile" RENAME COLUMN "debt" TO "total_debt";
ALTER TABLE "UserProfile" ADD COLUMN "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "UserProfile" ADD COLUMN "updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "UserProfile" ALTER COLUMN "updated_at" DROP DEFAULT;
