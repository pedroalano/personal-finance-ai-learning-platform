-- CreateEnum
CREATE TYPE "Difficulty" AS ENUM ('BEGINNER', 'INTERMEDIATE', 'ADVANCED');

-- AlterTable Module: convert difficulty TEXT -> Difficulty (preserve values when present)
ALTER TABLE "Module" ALTER COLUMN "difficulty" TYPE "Difficulty" USING (
  CASE upper("difficulty")
    WHEN 'BEGINNER' THEN 'BEGINNER'
    WHEN 'INTERMEDIATE' THEN 'INTERMEDIATE'
    WHEN 'ADVANCED' THEN 'ADVANCED'
    ELSE 'BEGINNER'
  END::"Difficulty"
);

-- AlterTable Module: add timestamps (default for backfill, then drop on updated_at for @updatedAt)
ALTER TABLE "Module" ADD COLUMN "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "Module" ADD COLUMN "updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "Module" ALTER COLUMN "updated_at" DROP DEFAULT;

-- AlterTable Topic: add timestamps
ALTER TABLE "Topic" ADD COLUMN "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "Topic" ADD COLUMN "updated_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "Topic" ALTER COLUMN "updated_at" DROP DEFAULT;
