CREATE TYPE "public"."payment_types" AS ENUM('PACKAGE', 'BID', 'RAFFLE');--> statement-breakpoint
CREATE TYPE "public"."refund_reasons" AS ENUM('AUCTION_CREATION_FAILED', 'CLASSIFIED_CREATION_FAILED', 'BID_FAILED', 'RAFFLE_TICKET_FAILED', 'CONDITION_NOT_MET', 'REQUESTED_BY_ADMIN', 'OTHER');--> statement-breakpoint
CREATE TYPE "public"."refund_status" AS ENUM('PENDING', 'PROCESSING', 'COMPLETED', 'FAILED');--> statement-breakpoint
CREATE TABLE "refunds" (
	"id" serial PRIMARY KEY NOT NULL,
	"user_id" integer NOT NULL,
	"payment_intent_id" text NOT NULL,
	"stripe_refund_id" text,
	"amount" real NOT NULL,
	"currency" text DEFAULT 'gbp' NOT NULL,
	"reason" "refund_reasons" NOT NULL,
	"reason_details" text,
	"status" "refund_status" DEFAULT 'PENDING' NOT NULL,
	"listing_id" integer,
	"listing_type" text,
	"bid_id" integer,
	"package_id" integer,
	"processed_by" integer,
	"error_message" text,
	"created_at" timestamp DEFAULT now(),
	"completed_at" timestamp
);
--> statement-breakpoint
ALTER TABLE "api_keys" ALTER COLUMN "created_at" SET DEFAULT '2025-12-03T14:31:02.363Z';--> statement-breakpoint
ALTER TABLE "api_keys" ALTER COLUMN "updated_at" SET DEFAULT '2025-12-03T14:31:02.363Z';--> statement-breakpoint
ALTER TABLE "blacklist_users" ALTER COLUMN "created_at" SET DEFAULT '2025-12-03T14:31:02.361Z';--> statement-breakpoint
ALTER TABLE "users" ALTER COLUMN "created_at" SET DEFAULT '2025-12-03T14:31:02.360Z';--> statement-breakpoint
ALTER TABLE "payment_session" ADD COLUMN "payment_type" "payment_types" DEFAULT 'PACKAGE';--> statement-breakpoint
ALTER TABLE "refunds" ADD CONSTRAINT "refunds_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;