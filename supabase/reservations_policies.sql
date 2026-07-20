-- reservations 테이블 RLS 정책
-- 권한 표:
--   anon (손님)        : insert만 가능
--   authenticated (사장): select · update · delete 가능 (insert는 불가)
-- 표에 없는 조합(anon의 select/update/delete, authenticated의 insert)은
-- 정책을 만들지 않는 것만으로 자동 차단된다.

-- 1. RLS를 켠다. 이게 켜져 있어야 아래 정책들이 의미가 있다.
--    (RLS가 꺼져 있으면 테이블 소유자 권한으로 전체 접근이 허용되어 버린다)
alter table reservations enable row level security;

-- 2. 손님(anon)은 예약 접수(insert)만 가능
create policy anon_insert
on reservations
for insert
to anon
with check (true);

-- 3. 사장(authenticated)은 전체 예약 목록 조회 가능
create policy authenticated_select
on reservations
for select
to authenticated
using (true);

-- 4. 사장(authenticated)은 상태 변경(대기 → 확정) 가능
create policy authenticated_update
on reservations
for update
to authenticated
using (true)
with check (true);

-- 5. 사장(authenticated)은 접수 삭제 가능
create policy authenticated_delete
on reservations
for delete
to authenticated
using (true);
