-- CampusClass 056 — least-privilege grants for the shared SheDo Supabase project.
-- Keep CampusClass tables private from the anonymous API role while preserving
-- authenticated and service_role grants and all existing RLS policies.
begin;

revoke all privileges on table
  public.academic_certificates,
  public.achievements,
  public.bulk_account_batches,
  public.bulk_account_rows,
  public.class_messages,
  public.class_schedule_entries,
  public.class_stream_posts,
  public.class_syllabi,
  public.class_topics,
  public.course_lessons,
  public.course_modules,
  public.courses,
  public.lesson_progress,
  public.personal_notes,
  public.quiz_attempts,
  public.quizzes,
  public.stream_attachments,
  public.stream_comments,
  public.stream_targets,
  public.student_achievements,
  public.student_learning_stats,
  public.todo_items
from anon;

-- These are trigger functions, not public API operations. Preserve their
-- authenticated/service execution grants after removing PUBLIC/anon access.
revoke all on function public.queue_published_library_index()
  from public, anon;
grant execute on function public.queue_published_library_index()
  to authenticated, service_role;

revoke all on function public.mark_library_index_completed()
  from public, anon;
grant execute on function public.mark_library_index_completed()
  to authenticated, service_role;

commit;
