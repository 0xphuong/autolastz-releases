# Changelog — AutoLastZ

Mirror of the changelog of AutoLastZ (a bot for the PC client of *Last Z: Survival Shooter*). Installers for each
version are on [Releases](https://github.com/0xphuong/autolastz-releases/releases); the app reads [`versions.json`](versions.json) to update itself.

## [3.35.2] — 2027-01-01

### Fixed
- Radar (game command): task rewards were never claimed — the game's *Nhận nhanh* command ran without error but claimed nothing. When it claims nothing, the bot now taps the *Nhận nhanh* button on the open radar screen like a player, and logs the command result and task states once for debugging.

## [3.35.1] — 2027-01-01

### Fixed
- Radar (game command): *Giúp Đỡ Đồng Minh* tasks pressed the ally base's *Tiếp viện* button instead of *Hỗ trợ*, closed the march popup and retried the same tasks every minute. Ally help now only uses the help button, counts a task as done only when the game marks it done, and a task that cannot be done is skipped for 30 minutes.
- Side jobs that run only by game command (truck robbing search, bounty scan…) now watch for a new treasure while they wait, so they stop and go to the treasure at once (before, the truck search kept refreshing until it finished its round).

## [3.35.0] — 2026-12-31

### Added
- **Bạo Quân Zombie — recall squads before the boss** (`events.zombie.recall_min`, default 5, 0 = off; needs game commands): from that many minutes before the boss time read from the game until the boss ends, the bot calls home the squads that have a role (*Tạo* / *Vào*; with no role set, every squad) that are out on the map — except squads already in a rally and squads digging a treasure. Each march is recalled once per check, at most 3 times per boss. During that window gathering, monsters, BOSS, radar, season treasure, TvT and the long jobs (arena, truck robbing, bounty, scouting, daily rewards) wait, and Bạo Quân is checked before every other side job, so a squad that comes home creates or joins a rally again right away. Kho Báu still has priority.

## [3.34.0] — 2026-12-31

### Added
- **Đấu trường** (`events.arena = {enabled, daily 5}`, new card in *Việc hằng ngày*, needs *Nhiệm vụ hằng ngày* + its *Bàn tay vàng*, license `event`): plays the day's free arena challenges. Of the 5 opponents the game offers, it picks only those with lower power than your arena team, and among them the highest score. Every step is shown on screen like a player: open *Đấu Trường* → *Khiêu chiến* → the opponent's challenge button → *Chiến Đấu* → the fight plays out (~35 s, no skip) → close the result → back to the world map. Never buys extra tickets with gold. With no weaker opponent it presses *Làm mới miễn phí* once a day (only while the button is free — the game's own daily refresh count, so a Stop / Start does not refresh twice; paid refresh never), otherwise it looks again 30 min later. Logs each fight as win / loss with score and rank change.
- **Trinh sát — alliance mode** (`combat.scout.alliance_mode` = `skip` | `only`): the alliance list is shared by two modes, picked at the top of the list card. *Không trinh sát* (default, as before) scouts every alliance except the listed ones; *Chỉ trinh sát* scouts only bases of the listed alliances (players without an alliance are skipped, and an empty list scouts nothing).

## [3.33.1] — 2026-12-31

### Added
- **Radar — hold rewards on chosen days** (`radar.hold_days`, default Thursday and Sunday, by game day — it changes at 09:00 Vietnam time): the bot still does radar tasks but does not press *Nhận nhanh*, so the rewards are claimed on Friday / Monday when the VS event scores radar. Day chips under *Nhận thưởng* in the Radar detail; none selected = claim every day. Applies to both the screen flow and game commands.

## [3.33.0] — 2026-12-30

### Added
- **Huấn luyện** card (group *Phát triển*, license *Xây dựng*, game commands only — the Frida agent attaches when the card is on). Every minute it reads the three barracks: finished training is collected, and an idle barracks trains the highest unlocked soldier level, as many as one batch allows. Training always comes first; only when a barracks cannot train (no room, not enough resources…) does it use *Tăng Hạng* to upgrade the lowest upgradable soldiers to the top level (switch *Tăng hạng khi không luyện được*, default on). Never uses *Hoàn thành ngay*, diamonds or speed-up items: while it presses the button only `army.add` without gold / items and `soldier.up` with `isGold = false` are let through, and any confirm or purchase window the game tries to open counts as "cannot". A barracks that can do neither is retried after 15 minutes.

## [3.32.4] — 2026-12-30

### Fixed
- The ⚠ error mark on the *Săn Kho Báu* card showed after every Start: the *Bàn tay vàng (gỡ lỗi)* info line written when the agent attaches contains the word "lỗi" and was counted as an error. "gỡ lỗi" (debug) lines are no longer treated as errors.

## [3.32.3] — 2026-12-30

### Changed
- **Trinh sát — alliance picker redesigned:** chosen alliances are chips at the top (× to remove, *Bỏ hết*); below, a one-row-per-alliance table with tabs *Top 100* / *Thấy trên bản đồ* / *Đã chọn*, showing rank, tag, name, power and houses seen; search box, Enter adds a typed tag; quick buttons *Bỏ qua top 5 / 10 / 20*.
- **Quà hằng ngày runs every 6 hours from the game's 09:00 reset** (09:00 · 15:00 · 21:00 · 03:00 Vietnam time), once per slot. The finished slot is saved in `ui_state.json`, so Stop / Start does not run it again; a run cut short by a treasure or Stop is retried 10 minutes later. The *Chạy mỗi* setting is gone; the queue shows the next run time.

### Fixed
- The one-time alerts of Zombie Công Thành ("gọi mọi xe về nhà để thủ…") and Bạo Quân Zombie (boss time) were sent again after every Stop / Start, because "already sent" was only kept in memory. It is now saved in `ui_state.json`, so each siege / boss is alerted once.

## [3.32.2] — 2026-12-30

### Changed
- **Bạo Quân Zombie follows the boss time from the game.** The *Bắt đầu ngay* / *Theo lịch* modes are gone. With game commands the bot reads the boss time the game shows (on a season-4 account it is known ~2 h 20 min ahead, together with the boss tile), acts only from that time to the end, and does not look for the skull icon outside it. Squads with the *Vào tổ đội* role join allies' rallies as soon as the boss is up, even without the skull icon. One Telegram / Zalo alert with the boss time per boss (new switch on the detail page). Without game commands it still runs while the skull icon is shown.
- Zombie Công Thành / *Huyết Tộc Tập Kích*: the detail page says it follows the time from the game.

## [3.32.1] — 2026-12-30

### Fixed
- *Chia sẻ lên nhóm* counted its daily limit by the PC calendar day (reset at midnight) instead of the game day (reset at 09:00 Vietnam time). Shares made before 09:00 were counted for the new game day, so the bot reported the limit as reached and shared nothing. The *Cướp treo thưởng* daily count and the "today" figures on the detail pages now use the game day too.

## [3.32.0] — 2026-12-30

### Added
- **Apply changes without stopping:** when a setting is changed while the bot runs, a bar at the bottom says the change is not applied yet, with a *Chạy lại ngay* button (stop, wait until stopped, start again).
- **Feature errors on the cards:** a feature whose last run logged an error shows a small ⚠ with the time on its card, and its detail page shows the error line with a link to the log. Cleared on Start.
- **Server chips:** server lists (Cướp treo thưởng, Cướp xe tải, Chia sẻ lên nhóm) are chips — type `549` or `540-555`, press Enter, remove with ×; the total number of servers is shown next to them.
- **Treasure history on the overview:** the *Kho báu* tile also shows wins over the last 7 days and opens the treasure history when clicked.

### Fixed
- Zombie Công Thành (season 4: *Huyết Tộc Tập Kích*): before the siege starts the game only fills the time the R4 picked (`readyTime`); the start / end fields stay 0 until the zombies arrive. The bot now uses that time, so squads are recalled `recall_min` minutes **before** the siege instead of only once it has started (end time estimated at +105 min until the game sends it). Measured on a season-4 account on 30/12.

## [3.31.1] — 2026-12-30

### Fixed
- The game window is checked every 5 minutes and set back to 720×950 if it changed size. On 30/12 a reconnected remote-desktop session shrank the window to 720×895 while the game ran; every screen template was then off, so the bot won treasures (via *Bàn tay vàng*) but could not open alliance chat to send the thank-you.
- Thank-you sticker: if the chosen sticker is below the bottom edge of the sticker panel, the bot swipes the panel up (up to 3 times) to find it instead of giving up.

## [3.31.0] — 2026-12-29

### Added
- *Bàn tay vàng*: a separate claim-time tier for chosen treasure kinds (*Săn Kho Báu → Mức riêng theo loại kho báu*). The tier in *Thời gian giành hòm* stays the default; pick a second tier and the kinds it applies to — e.g. default 0.20–0.25 s, and 0.25–0.30 s for Resource (Tài nguyên) and Speed-up (Tăng tốc) treasures. The log says when a treasure uses the separate tier.
- **Trinh sát** (scout — new card in *Cướp & chia sẻ*, needs *Bàn tay vàng* of *Chiến đấu*): the bot searches the **whole map** (nearest to your base first) and sends the game's own scout (the scout slots, not your squads) to bases that match: **no shield**, not your alliance, not in the excluded list, HQ level in a range, not scouted in the last N hours. Up to 3 bases per round (adjustable), each scouted exactly once, then a 10-minute rest (adjustable). The excluded-alliance list is picked from the server's top 100 alliances by power (read from the in-game leaderboard, with name and power, searchable) or typed by hand. Scout reports are read from the game's mail: food, wood, electricity, Z coins, soldiers — shown in the card and sent to Telegram / Zalo (optionally only when the total is above a threshold).

### Changed
- Detail pages show more of what happened and hide rarely-touched settings:
  - **Săn Kho Báu**: a 7-day history table (time, won / lost, how long after the burst the first command was accepted, rank, treasure kind, method). With *Bàn tay vàng* on, its card moves to the top and the tap-spam card is dimmed (only used if the game command fails); tap rate / hold / jitter sit under a collapsed *Nâng cao*.
  - **Cướp xe tải**: "Today x/4 · last: won HH:MM · name #server" at the top.
  - **Cướp treo thưởng**: today's count at the top; colour + reward condition first; scan timing under *Nâng cao*.
  - **Đào tài nguyên**: pick the squads by tapping a squad column instead of a number; the Kim cương section collapses when diamonds are not picked or not licensed.
  - **Quái mùa giải**: each schedule slot (and the plain count) shows the estimated fuel; red when it exceeds max fuel.
  - **Quà hằng ngày**: the eight switches are a chip grid, each with ⓘ and the time it last ran (⚠ = error).
  - **Chiến bị toàn diện**: progress bars with chest milestones (✓ claimed, ! reached but not claimed) for the current slot and today's medals.
  - **Chia sẻ lên nhóm**: the selected rooms are listed at the top; new switch *Điều kiện giống Cướp xe tải* reuses the power / orange-shard / server conditions of *Cướp xe tải*.
- History lives in `ui_state.json` next to `config.json` (display only).

## [3.30.0] — 2026-12-29

### Added
- **Zombie Công Thành** (zombie siege — new card in *Đánh quái & chiến đấu*, needs *Bàn tay vàng* / game commands): the bot reads the siege start time from the game (the time chosen by R4). 5 minutes before it (adjustable) it recalls every squad that is out — gathering, reinforcing, in a rally, camped — so they defend the base. Until the siege ends, every job that sends squads out (gathering, season monsters, rallies, Bạo Quân, BOSS, radar, season treasure, TvT) pauses; Kho Báu only claims the chest and does not send a squad to dig. Telegram / Zalo alert when the recall starts.
- **Restart the game when it gets heavy** (*Cài đặt → Game*, on by default, limit 5 GB): the game leaks memory over long sessions (Windows flagged Survival.exe) and now and then hangs or stops loading content. When the game's memory goes over the limit, the bot restarts the game while idle (no treasure pending). Game memory is written to the log every 10 minutes.
- **Bạo Quân Zombie — a role per squad**: for each squad choose *Tạo tổ đội* (create a rally), *Vào tổ đội* (join a rally) or *Không dùng* (unused) — e.g. squad 1 only creates rallies and the others join allies' rallies. A creating squad: tap the skull → Tổ Đội, then that exact squad is picked; a joining squad joins an ally's boss rally that still has room. The job queue shows when the boss opens. With no roles set it works as before.

### Fixed
- *Bàn tay vàng* stopped working for a whole night: at some point the game swapped its internal Lua state and every game command timed out ("game không gọi lua_pcall") until morning — no chest claimed (0 commands sent), no Chiến bị, radar or lì xì via game commands. Now, after 3 timeouts in a row, the bot re-attaches to the game by itself.
- *Bàn tay vàng* (wait-for-burst tiers): no more fixed 0.6 s wait. When allies pull squads out and back in, the chest can burst seconds later than estimated — the bot used to give up waiting and send early (16:08: claimed at +0.17 s instead of the 0.25–0.30 tier). Now the bot waits until the burst packet arrives, and only streams commands when the network has been silent for over 1 second (a real disconnect).

## [3.29.0] — 2026-12-28

### Thay đổi
- Cài đặt chia thành các tab: Game · Xe & thể lực · Thông báo · License · Nâng cao. Tab License có chấm đỏ khi license có vấn đề hoặc có bản cập nhật.
- Chữ trên giao diện gọn hơn: mỗi mục một câu ngắn, phần giải thích chi tiết bấm nút ⓘ để xem. Bỏ chữ "Chỉ game PC" và các chuỗi bước kiểu "bấm … → … →"; viết đồng bộ đơn vị (giây / phút).
- Trang chi tiết từng tính năng: tên và công tắc luôn cùng một hàng, ngay dưới là trạng thái lúc bot chạy (như trên thẻ, vd "sau 0:40 · chờ xe 2/3"). Các nút chọn nhiều lựa chọn xuống hàng riêng, rộng hết khung (hết bị cắt chữ / vỡ dòng ở cửa sổ hẹp). Thêm nhiều mục chữ dài được rút gọn, chi tiết sau ⓘ.
- Trò chuyện AI chia tab: Trả lời · Nhân vật · Cá nhân · AI · Nhịp & giới hạn · Trí nhớ. Tab AI có chấm đỏ khi chưa điền khoá API / địa chỉ.

### Bỏ
- Bỏ hẳn hỗ trợ LDPlayer (điều khiển game Android qua ADB): không còn dò máy LDPlayer trong danh sách cửa sổ, không còn mục LDPlayer / ADB trong Cài đặt → Game, không còn tự mở lại LDPlayer. Chỉ chạy game PC. Cấu hình `adb` cũ bị bỏ qua.

## [3.28.0] — 2026-12-28

### Thay đổi
- Màn Tính năng xếp lại theo mục đích: Kho báu · Việc hằng ngày · Cướp & chia sẻ · Đánh quái & chiến đấu · Phát triển · Trò chuyện AI. Mỗi thẻ một việc: thẻ *Chiến đấu* tách thành Hỗ trợ Liên Minh, Chủ động tổ đội, Cướp xe tải, TvT; thẻ *Nhiệm vụ hằng ngày* tách thành Chiến bị toàn diện, BOSS Cuồng Bạo, Nhiệm vụ Radar, Cướp treo thưởng. Thẻ gọn hơn (mô tả một dòng); bật thẻ là tự bật các công tắc chung nó cần. Bàn tay vàng dùng chung hiện ở đầu mỗi thẻ cần nó.
- Chia sẻ lên nhóm chỉ chạy sau khi cướp xe tải (đủ lượt của game) và cướp treo thưởng (đủ lần trong ngày) đã xong; hàng đợi ghi rõ đang chờ gì.

### Thêm
- Màn khoá license: mở app mà chưa có license còn hiệu lực (chưa kích hoạt, hết hạn, bị khoá) thì chỉ hiện ô nhập license key — không xem được Tổng quan, Tính năng, Nhật ký, Cài đặt cho tới khi kích hoạt xong.
- Tổng quan: thẻ **Hôm nay** — tiến độ huy chương Chiến bị toàn diện (mốc 18 = đủ 3 rương), cướp xe tải, cướp treo thưởng, Kho Báu mùa giải, BOSS, chia sẻ; bấm một dòng để mở thẻ đó.
- Ô Thể lực ghi nhiên liệu còn trong túi (đọc từ game mỗi 5 phút).
- Hàng đợi: dòng thiếu cài đặt (chưa chọn kênh, chưa nhập server, cần Bàn tay vàng…) tô đỏ với nhãn *cần chỉnh*; bấm dòng nào cũng mở thẻ của việc đó.
- Ô số liệu phiên này: Kho báu thắng/thua, Cướp (xe · treo thưởng · mùa giải), Tổ đội, Đào (+ lì xì, quà).

### Sửa
- Kho báu của liên minh khác không còn được báo Telegram / Zalo và không được đưa vào danh sách giành (vd 28/12 báo cả máy bay của [korw] và định đi giành nó trước): lúc Start bot đọc tên viết tắt liên minh của mình trong game (lệnh game) và lọc theo đó khi mạng chưa biết id liên minh.

## [3.27.2] — 2026-12-27

- **Kho Báu mùa giải bằng lệnh game** (khi đã gắn Bàn tay vàng ở bất kỳ thẻ nào): đọc thẻ *Sở Trường Mùa Giải — Kho Báu*
  trong chat Liên Minh, nhảy tới kho, bấm Công và xuất một xe rảnh bằng lệnh của game. Lượt cướp hôm nay đọc trong game,
  đủ **2/2** thì thôi tới ngày sau; hàng đợi ghi *đủ 2/2 lượt hôm nay*. Mỗi kho báu chỉ thử một lần; thiếu thể lực thì
  tự bổ sung nhiên liệu. Không có Frida thì chạy cách bấm màn hình như cũ.

- **Sửa đếm xe bằng lệnh game:** máy có đội hình thứ 4 đã hết hạn thuê (màn hình chỉ hiện 3 xe) bị bot coi là 4 xe, rồi
  cứ chọn xe 4 không được ("không chọn được xe 4/4"). Giờ số xe = số game cho dùng (đang đi + rảnh).

## [3.27.1] — 2026-12-27

- **Sửa Trò chuyện AI tự trả lời tin cũ:** khi game nạp muộn lịch sử chat riêng (lúc mở danh sách chat), tin cũ hàng giờ
  bị coi là tin mới và AI trả lời. Giờ chỉ trả lời tin gửi trong 5 phút gần nhất; tin cũ chỉ dùng làm ngữ cảnh. Bỏ qua câu
  tự động của game khi kết bạn (*"Tôi đã chấp nhận lời mời kết bạn…"*).

## [3.27.0] — 2026-12-27

- **Hàng đợi việc làm lại:** việc đang chạy và đến lượt lên đầu, rồi tới việc có giờ (sớm trước, tự đếm lùi), cuối là việc
  chờ điều kiện (lý do ghi dòng nhỏ bên dưới). Việc đã xong trong ngày (BOSS 4/4, cướp đủ lượt…) gom vào ô *Xong hôm nay*
  cuối thẻ. Chia sẻ lên nhóm ghi rõ vì sao không làm; lúc tập trung Chiến bị Xe Độ các việc khác ghi *chờ Xe Độ đủ điểm*.

- **Tự bổ sung nhiên liệu** (Cài đặt → *Tự bổ sung nhiên liệu*, mặc định bật, cần Bàn tay vàng): khi đánh quái mùa giải
  (kể cả Chiến bị Xe Độ), BOSS hay cướp Kho Báu mùa giải mà thiếu thể lực, bot dùng vật phẩm nhiên liệu +10 / +50 có sẵn
  trong túi cho đủ lượt đó rồi làm tiếp — lệnh *Dùng* của chính game. Không bao giờ dùng KC; hết vật phẩm thì nghỉ như cũ.

- **Bàn tay vàng giữ đúng mức đã chọn:** máy chủ đẩy "gói nổ" (giờ nổ chính xác) ngay lúc hòm nổ. Mức ≥ khứ hồi (vd.
  0,25–0,30 giây): bot không gửi gì trước gói nổ, gói về thì gửi đúng giờ nổ + mức − khứ hồi — không còn phụ thuộc
  ước tính (27/12 09:17 ước tính sớm 359 ms nên trúng ở +0,02 giây). Mức thấp hơn: lệnh đầu bị trả "chưa nổ" thì
  ngừng gửi, chờ gói nổ. Không thấy gói nổ tới cuối mức + 0,6 giây thì gửi liên tục như cũ.

- **Phát hiện kho báu bằng Bàn tay vàng:** khi bật Bàn tay vàng của Kho Báu, bot đọc thẳng thẻ *Khám Phá Kho Báu* trong
  chat Liên Minh của game (toạ độ, server, mã kho báu) mỗi 2 giây — không còn phụ thuộc ghim chat bị tin mới che — rồi
  nhảy tới bằng lệnh game và vào canh như bấm máy bay. Thẻ *đã được khám phá xong* cùng kho báu = bỏ qua. Việc phụ đang
  chạy cũng dừng ngay khi có thẻ mới. Chỉ đọc chat, không gửi gì.

### Thêm
- **Chiến bị toàn diện** (trong Nhiệm vụ hằng ngày, cần Bàn tay vàng, chỉ game PC): đọc lịch 7 ngày × 6 mốc của sự kiện
  từ game, mốc đang chạy, điểm và các rương; chọn nhiệm vụ muốn làm.
  - **Mở rộng quân đội** tự làm tới đủ 3 rương: chỉ dùng vật phẩm Tăng Tốc Huấn Luyện cho lính đang luyện rồi thu nhận lính
    (không dùng loại tăng tốc chung, không KC). Chưa tự luyện lính mới — doanh trại rảnh thì báo trong log.
  - **Cường Hóa Xe Độ** tự làm: đánh quái mùa giải theo loại + cấp đã chọn ở thẻ Quái mùa giải (dùng được cả khi thẻ đó
    tắt, không đụng bộ đếm số lần của thẻ), đánh tới khi đủ điểm mốc. Mùa 1: Zombie 4 250–5 100 điểm / con, tổ đội Zombie
    Khổng Lồ 8 150–10 200 điểm (Lv9–10 ≈ 15 lần cho 150 000).
    Mỗi lúc chỉ làm một nhiệm vụ: khi mốc Xe Độ chưa đủ điểm, bot chỉ đánh quái cho nó (các việc phụ khác chờ), kho báu
    vẫn ưu tiên số 1.
  - **Bồi Dưỡng Tướng** tự làm: tăng cấp tướng chưa tối đa theo thứ tự màn Tướng, chỉ dùng EXP sẵn có (không vật phẩm,
    không KC), mỗi lần một cấp rồi đọc lại điểm.
  - Báo **HOÀN THÀNH** khi đã nhận đủ rương của mốc, **KHÔNG HOÀN THÀNH** khi hết giờ mốc mà chưa đủ (nhiệm vụ đang bật).
    Những gì đã báo / ghi log được lưu theo ngày game (đổi lúc 9h sáng), nên Start/Stop app không báo lại.
  - Sau khi game mở lại, lịch tuần chưa nạp không còn làm hỏng cả lượt kiểm tra (dùng lịch đã lưu).
  - **Tự nhận rương** mốc giờ khi đạt điểm (cả nhiệm vụ làm tay) và rương **Huy chương hôm nay**; báo Telegram / Zalo khi
    nhận được, và khi có mốc đạt mà chưa nhận được.

## [3.26.1] — 2026-12-26

### Sửa
- Cướp treo thưởng (quét bằng lệnh game): báo "đã cướp đủ 5 lần hôm nay" dù hôm nay chưa cướp. Game sang ngày theo giờ
  của game, không phải nửa đêm máy tính: sau 0 giờ bot đọc số lượt cũ của hôm trước và ghi đủ 5/5 cho cả ngày. Giờ bot
  luôn lấy số lượt cướp của game làm chuẩn, đọc trước mỗi lượt.

## [3.26.0] — 2026-12-26

### Thêm
- **TvT — đánh xe địch** (trong Chiến đấu, cần Bàn tay vàng, chỉ game PC): tìm xe địch gần nhà mình nhất (tính theo chỗ
  nhà đang đứng, kể cả lúc viễn chinh) và gửi xe đi đánh. Chọn được số xe đi đánh (1 = chỉ xe 1, 2 = xe 1 và 2…, không
  bao giờ dùng xe cuối cùng), khoảng cách tối đa, sức mạnh tối đa, liên minh bỏ qua. Mặc định tắt; đang có khiên Bảo Vệ
  Chiến Tranh thì không đánh trừ khi bật "Cho phép mất khiên".

### Sửa
- Chia sẻ lên nhóm: báo "không chọn được kênh" dù đã tìm được xe — bot chọn kênh lúc cửa sổ Chia sẻ của game chưa nạp xong
  danh sách kênh; giờ chờ nạp xong rồi mới chọn.
- Chia sẻ xe tải: mô tả rõ hơn hai ô "Nghỉ giữa hai lượt tìm" và "Mỗi lượt tìm trong".

## [3.25.1] — 2026-12-26

### Sửa
- Chia sẻ lên nhóm: mục **Chat riêng** không còn tự đóng lại sau khoảng 1 giây.

### Thêm
- Chia sẻ lên nhóm: nút **Làm mới danh sách** đọc ngay danh sách kênh chia sẻ mới nhất từ game (không cần Start bot),
  kèm giờ cập nhật lần cuối.

## [3.25.0] — 2026-12-26

### Thêm
- **Chia sẻ lên nhóm** (thẻ mới trong nhóm Chiến đấu, chỉ game PC): tự tìm xe tải và nhiệm vụ treo thưởng đạt điều kiện
  rồi chia sẻ vào các kênh bạn chọn — Liên Minh, nhóm chat riêng, chat riêng, kênh tiếng Việt, Thế giới — đúng như bấm
  nút Chia sẻ của game. Danh sách kênh đọc thẳng từ game (giống danh sách game hiện khi bấm Chia sẻ). Điều kiện xe tải
  như Cướp xe tải (lực chiến tối đa, mảnh tướng cam, server), điều kiện treo thưởng như Cướp treo thưởng (màu, phần
  thưởng, server). Mỗi xe / nhiệm vụ chỉ chia sẻ một lần; chỉnh được số lần chia sẻ tối đa mỗi ngày cho từng loại.

## [3.24.0] — 2026-12-26

### Thêm
- Xây dựng có **Bàn tay vàng** (chỉ game PC): mỗi 30 giây đọc công nhân trong game — công trình xuống mức tăng tốc miễn
  phí (Sofia) thì hoàn thành ngay, công trình chưa xin hỗ trợ thì xin Liên Minh, có công nhân rảnh thì tăng cấp công
  trình game gợi ý như người bấm (bảng Công Nhân → Xây dựng → Tăng Cấp), chỉ khi đủ tài nguyên. Không cần về Trụ Sở dò
  icon / bong bóng; không bao giờ dùng kim cương. Vẫn theo "Bỏ qua công trình" và các công tắc cũ.

## [3.23.0] — 2026-12-26

### Thêm
- Chữa trị có **Bàn tay vàng** (chỉ game PC): chữa thương binh, xin Liên Minh trợ giúp và nhận lính chữa xong bằng lệnh
  của game — không mở Bệnh Viện, không cần nhìn icon. Vẫn theo "số lính mỗi lần chữa", không bao giờ dùng kim cương.
- Kim cương có **Bàn tay vàng** (chỉ game PC, trong thẻ Đào tài nguyên): đọc mỏ kim cương trong dữ liệu game quanh căn
  cứ (cấp, có người đào chưa) và gửi xe tới mỏ trống gần nhất bằng lệnh của game — không lăn chuột, không quét bản đồ
  bằng ảnh. Cấp thấp nhất chọn được 1–15.

### Sửa
- Hỗ trợ Liên Minh bằng lệnh game làm như người bấm: thấy icon bắt tay là gọi đúng hàm của icon (trước đây số liệu
  trong game báo 0 dù icon đang hiện nên bot bỏ qua); không thấy icon thì không gửi vô ích mỗi 15 giây.

## [3.22.1] — 2026-12-25

### Sửa
- Trò chuyện AI trò chuyện tự nhiên hơn: bỏ giới hạn "mỗi người cách nhau 2 phút" (chat riêng đáp 1 câu rồi im). Tin
  đầu chờ khoảng 1 phút cho người ta nhắn hết rồi đáp gộp; người ta nhắn tiếp thì vẫn đáp (ở Liên Minh không cần tag
  lại). Mỗi cuộc trò chuyện tối đa 10 phút rồi nghỉ 5 phút, hết nghỉ thì trả lời những tin chưa đáp — chỉnh được, lệch
  ngẫu nhiên cho giống người. Tối đa mỗi giờ mặc định 40 câu. Bạn tự chat thì AI chỉ nhường ở kênh đó.
- Tin nhắn thêm trong lúc AI đang soạn lại không còn bị mất.
- Trò chuyện AI ở Liên Minh chỉ trả lời khi người ta gọi tên mình (tag, hoặc ghi tên / tên gọi khác); tên được so có
  dấu — tên gọi "San" không còn khớp nhầm chữ "sẵn" (trước đó AI trả lời "chưa" cho câu hỏi người khác).

### Thêm
- Thông tin cá nhân (tên gọi, giới tính, tuổi, nơi sống, nghề, sở thích): AI không tự kể, chỉ trả lời khi có người hỏi,
  luôn nhất quán; số điện thoại, Facebook, Zalo, ảnh thật thì luôn từ chối khéo.
- Thẻ "Bot tự biết từ game": tên nhân vật, server, liên minh, chức, lực chiến và R5 / R4 của liên minh (đọc từ game mỗi
  lần Bắt đầu, AI tự dùng). Tên gọi khác hiện tên bot tự nhận và gợi ý tách từ tên nhân vật (bấm để thêm); ô Tên gọi trống
  thì lấy tên gọi khác đầu tiên.
- Ba nhân vật có đoạn chat mẫu để AI học giọng; AI viết như người Việt chat game (chữ thường, viết tắt, theo kiểu gõ của
  người ta), Liên Minh ngắn, chat riêng hỏi lại cho câu chuyện tiếp tục; "Trầm tính" ngắn nhưng không cộc lốc.

## [3.22.0] — 2026-12-25

### Thêm
- **Trò chuyện AI** (thẻ mới, chỉ game PC): khi có người nhắc tới nhân vật ở chat Liên Minh (tag tên, ghi tên hoặc biệt
  danh) hoặc nhắn chat Riêng, AI trả lời thay bạn như người chơi thật, không để lộ là AI. Đọc chat và gửi tin bằng hàm
  chat của game (không mở chat trên màn hình). AI dùng Google Gemini (khoá miễn phí ở Google AI Studio) hoặc nhà cung
  cấp tuỳ chỉnh theo chuẩn OpenAI (OpenRouter, Groq, DeepSeek, Ollama trên máy…); model theo thứ tự ưu tiên, hết lượt
  thì tự chuyển model sau.
  - Ba mẫu nhân vật: Thân thiện, Trầm tính, Lầy lội (sửa được), thông tin chung, tên gọi khác, tiếng Việt / tiếng Anh.
  - Chờ như người đọc và gõ; không chat khi đang giành kho báu; bạn tự chat thì AI nghỉ; giới hạn số câu mỗi giờ và
    mỗi người.
  - Câu trả lời có dấu hiệu lộ là AI bị huỷ; lỗi gì cũng im lặng. Việc AI không tự quyết (xin đồ, hẹn đánh, dời thành,
    lệnh R4/R5, cãi nhau) được báo Telegram / Zalo.
  - Trí nhớ: chat gần nhất, phiên trò chuyện theo từng người, ghi chú dài hạn về từng người (xem / xoá trên giao diện).
  - Nút *Thử AI* hỏi model với một tin mẫu, không gửi gì vào game.

## [3.21.0] — 2026-12-24

### Thêm
- **Cướp xe tải** (thẻ Chiến đấu, cần Bàn tay vàng — chỉ game PC): mỗi lượt bấm Làm mới danh sách xe tải của người khác
  liên tục trong 1 phút, gặp xe có lực chiến dưới mức đặt (mặc định 8M) và đủ Mảnh Tướng Cam Vạn Năng (mặc định 2) thì
  cướp ngay; xong nghỉ 3 phút để canh kho báu. Lọc server được cướp / không cướp. Trận cướp đánh bằng đội tướng, không
  dùng xe, không tốn thể lực; đủ 4 lượt mỗi ngày thì tự nghỉ. Báo Telegram / Zalo kết quả.
- **Bàn tay vàng cho Lì xì Liên Minh** (công tắc trong thẻ Lì xì, chỉ game PC): đọc danh sách lì xì trong game mỗi 5 giây
  và nhận ngay bằng nút Nhận của game — không mở chat, không phải chờ ghim lì xì.

### Sửa
- Thông báo kho báu qua mạng vẫn ghi "AutoLastZ" thay cho tên nhân vật. Giờ tên được đọc ngay khi bấm Bắt đầu (với bất kỳ
  công tắc Bàn tay vàng nào) và được lưu lại, lần sau không bật Bàn tay vàng vẫn có tên.

## [3.20.0] — 2026-12-24

### Thêm
- **Bàn tay vàng cho Chiến đấu** (công tắc mới trong thẻ *Chiến đấu*, chỉ game PC): hỗ trợ Liên Minh và vào tổ đội bằng
  lệnh của game — không cần thấy icon bắt tay / đầu lâu, không mở bảng Chi Tiết Tổ Đội. Tổ đội: vào tổ đội cũ nhất còn
  chỗ, chọn xe rảnh trong "Xe được dùng", Hành Quân; tổ đội phải đi xa hơn 20 phút thì bỏ qua.
- **Bàn tay vàng cho Quái mùa giải** (công tắc mới, chỉ game PC): Zombie, Zombie Khổng Lồ (mùa 1), Người Sói,
  Succubus (mùa 4) — tìm quái đúng cấp, Công / Tổ Đội, chọn xe rảnh và Hành Quân bằng lệnh của game. Khủng long (mùa 3)
  vẫn bấm màn hình.

### Thay đổi
- Khi Bàn tay vàng đang bật ở bất kỳ thẻ nào, **số xe rảnh, xe nào đang bận và thể lực đọc thẳng trong game** thay cho
  đọc chữ trên màn hình — mọi tính năng xuất quân (đào tài nguyên, BOSS, radar, tổ đội, quái…) đều dùng.

### Sửa
- Bàn tay vàng làm hỏng game (không mở được bảng 🔍, game không gửi được lệnh tới khi khởi động lại) khi thử nút trên
  popup quái / nhiệm vụ radar.
- BOSS Cuồng Bạo và Radar bằng lệnh game (3.19.0) không đọc được BOSS / danh sách nhiệm vụ nên luôn quay về bấm màn hình.

## [3.19.1] — 2026-12-24

### Thay đổi
- **Thông báo Telegram / Zalo ghi tên nhân vật trong game** ở đầu tin (thay cho "LastZ" / "AutoLastZ"). Tên đọc từ game
  (Bàn tay vàng) hoặc từ gói tin; chưa đọc được thì vẫn ghi như cũ.

## [3.19.0] — 2026-12-24

### Thêm
- **Khởi động lại game mỗi ngày** (Cài đặt → Game, mặc định tắt): tắt mở lại game một lần mỗi ngày vào giờ đã chọn
  (mặc định 09:00, giờ Việt Nam UTC+7), rồi bot chạy tiếp. Đang canh / giành kho báu thì đợi xong mới khởi động lại.
  Báo Telegram / Zalo mỗi lần.
- **Nhiệm vụ hằng ngày: Bàn tay vàng** (chỉ game PC, mặc định tắt; công tắc riêng, không liên quan Bàn tay vàng ở Kho Báu). BOSS Cuồng Bạo: lấy boss từ game và mở thẳng
  bảng công boss — không vào trang Sự Kiện, không dò tab, camera không chạy đi. Radar: nhận thưởng, đọc danh sách nhiệm
  vụ trong game, Đến từng nhiệm vụ và bấm đúng nút (thu thập, tổ đội boss, đánh quái, giúp đồng minh) — không dò ghim
  trên màn hình. Chọn xe và bấm Hành Quân vẫn trên màn hình như cũ. Tắt thì chạy như trước.

- **Quà hằng ngày: Bàn tay vàng** (chỉ game PC, mặc định tắt): Thư, Quà Liên Minh và Thám Hiểm nhận thẳng bằng lệnh
  game, không mở bảng; Nhiệm vụ ngày và VIP (quà miễn phí, rương đăng nhập) cũng vậy, rồi bot vẫn mở bảng trên màn hình
  cho phần còn lại (Nhiệm vụ chính, ô miễn phí trong Shop VIP). Thưởng chiến đấu và Sự kiện vẫn làm trên màn hình.
- **Quà hằng ngày: Ưu đãi & Tiếp tế** — nhận quà miễn phí mỗi ngày ở *Ưu Đãi Mỗi Ngày* và *Tiếp Tế Siêu Cấp* (cửa
  hàng). Cần bật Bàn tay vàng.

### Thay đổi
- **Nhiệm vụ treo thưởng chuyển vào thẻ Nhiệm vụ hằng ngày** (bỏ thẻ riêng). Cài đặt cũ giữ nguyên; đang cướp treo
  thưởng thì sau khi cập nhật vẫn cướp như trước.

## [3.18.1] — 2026-12-23

### Thay đổi
- **Tách quét treo thưởng bằng lệnh game khỏi Bàn tay vàng.** Cướp treo thưởng có công tắc riêng **Quét bằng lệnh
  game** (chỉ game PC, mặc định tắt); Bàn tay vàng ở Kho Báu chỉ còn giành hòm / nhảy toạ độ / tiếp viện. Bật cái nào
  dùng cái đó, không cần bật cả hai. Tắt *Quét bằng lệnh game* thì treo thưởng tìm trên màn hình như cũ.

## [3.18.0] — 2026-12-23

### Thêm
- **Bàn tay vàng** (chỉ game PC, mặc định tắt) — Kho Báu → *Bàn tay vàng*: bot ra lệnh bằng chính các lệnh của game
  thay cho bấm màn hình.
  - **Giành hòm:** tới giờ nổ gửi thẳng lệnh nhận rương, liên tục tới khi giành được / hết hòm. **Thời gian giành hòm**
    = lệnh đầu tới máy chủ bao lâu sau giờ nổ: 0,05–0,10 / 0,10–0,15 (mặc định) / 0,15–0,20 / 0,20–0,25 /
    0,25–0,30 / 0,30–0,35 giây. Bot tự chỉnh giờ gửi theo kết quả mỗi lần. Log ghi mình đứng thứ mấy.
  - **Nhảy toạ độ** tới kho báu / nhà đồng minh bằng lệnh nhảy của game (~1 giây thay cho ~11 giây gõ bảng 🔍).
  - **Tiếp viện tăng tốc:** lấy đồng minh gần kho báu nhất từ danh sách liên minh, mở Tiếp viện bằng lệnh game, Hành
    Quân, chờ xe đóng quân rồi đổi đích xe sang kho báu. Chưa chạy với kho báu thật.
  - **Treo thưởng:** quét cả server (~3 phút), đọc thẳng từ game màu, đã xong chưa, còn lượt cướp không và phần thưởng
    khi cướp — không mở popup, không đọc ảnh. Cái nào đạt cài đặt thì **cướp ngay**, đóng popup thưởng, báo Telegram /
    Zalo, rồi quét tiếp. Lượt cướp hôm nay lấy theo game (gồm cả lượt tự cướp). Điều kiện *Rương* chỉ tính
    **Rương NV Treo Thưởng** (không tính Rương Tài Nguyên…). Không gắn được Bàn tay vàng thì treo thưởng chạy như cũ.
  - Không gắn được thì mọi việc chạy cách cũ.

## [3.17.4] — 2026-12-16

Bản này dựng lại từ **3.16.0** (bản chạy ổn): bỏ toàn bộ thay đổi của 3.17.0–3.17.3.

### Thay đổi
- **Bàn tay vàng là cách bấm mặc định** khi giành hòm trên game PC; bỏ công tắc bật / tắt và cách bấm cũ. LDPlayer
  vẫn bấm qua ADB như trước.
- Kho Báu → *Giành hòm*: bỏ dòng *Giờ giành hòm* và công tắc *Quay video lúc giành hòm*. Video chỉ quay khi chạy
  LDPlayer với chế độ phát triển (debug).

### Sửa
- **Treo thưởng không tìm thấy gì mấy hôm nay**: từ ~16/12 server mã hoá các gói bản đồ (vị trí camera, treo thưởng,
  nhà), bot không đọc được nữa nên cứ quay về Trụ Sở. Giờ bot tự nhận ra và chuyển sang **tìm trên màn hình** (bản đồ
  chiến lược). Tiếp viện qua mạng cũng tự bỏ qua. Kho báu qua mạng vẫn chạy như cũ (gói xe đào không bị mã hoá).
- Tìm treo thưởng trên màn hình ở game PC: mỗi lần kéo bản đồ dời ~32 ô nhưng bot chỉ dò dải giữa ~22 ô nên **bỏ sót
  khoảng 1/3 bản đồ**. Giờ dò gần cả màn hình, mỗi bước 30 ô — không sót và quét nhanh hơn ~2 lần.
- Sang ngày mới, treo thưởng quét lại từ server đầu tiên thay vì quét tiếp chỗ hôm trước.

## [3.16.0] — 2026-12-15

### Thêm
- **Cảm ơn bằng icon sau khi giành hòm**: Kho Báu → *Khi giành được hòm* → chọn *Tin nhắn* hoặc *Icon*. Với Icon,
  chọn một hoặc nhiều icon trong 10 icon của tab ngôi sao (chat → mặt cười vàng bên phải ô nhập → ngôi sao); mỗi lần
  gửi ngẫu nhiên một cái. Nút *Gửi thử* gửi icon luôn.
- **BOSS Cuồng Bạo nhận thưởng nhiệm vụ**: công đủ 4 lượt trong ngày thì mở trang BOSS → hộp quà *Thưởng SK* → tab
  *Cá Nhân* → bấm *Nhận* (một nút nhận cả 3 mốc 1/2/4 lần), mỗi ngày Tận Thế một lần.

## [3.15.1] — 2026-12-14

### Sửa
- **AutoLastZ luôn chạy bằng quyền Administrator**: mở app (kể cả khi bộ cài tự mở lại sau cập nhật) là Windows hỏi
  UAC một lần. Trước đây sau khi cập nhật app mở lại bằng quyền thường → Kho Báu qua mạng tự tắt ("cần chạy AutoLastZ
  bằng quyền Administrator"), bot canh đồng hồ màn hình mà người dùng không để ý (14/12 máy build).

## [3.15.0] — 2026-12-14

### Thêm
- **Nhiệm vụ hằng ngày** (thẻ mới, nhóm riêng): gom **BOSS Cuồng Bạo** (trước ở nhóm Sự kiện) và **Nhiệm vụ Radar**
  (trước là thẻ riêng); mỗi việc bên trong có công tắc riêng. Ai đang bật BOSS hoặc Radar thì thẻ mới tự bật sau khi
  cập nhật.
- BOSS Cuồng Bạo theo đúng luật nhiệm vụ ngày: chỉ dùng **xe 1**, công **4 lượt** mỗi ngày Tận Thế là xong — đủ thì
  nghỉ, sang ngày mới (9h sáng giờ máy) mới làm tiếp; còn thiếu lượt thì 30 giây sau công tiếp. Bỏ chế độ chạy theo lịch,
  bỏ ô chọn xe, bỏ ô giữ lại thể lực (vẫn cần đủ 10 thể lực mỗi lượt và mức sàn chung ở Cài đặt).

### Sửa
- **Đào tài nguyên: xe đang đào mà không hiện đồng hồ bị coi là rảnh** → cứ 10 phút bot lại đi tìm mỏ (máy .29: chỉ đào
  Kim cương, mỗi lượt quét gần 10 phút) dù 2 xe được dùng đều đang đào. Nay xe có huy hiệu hoạt động xanh lá (cuốc…) ở
  góc ảnh cũng tính là bận (BOSS, tổ đội… dùng chung cách đọc này).
- BOSS Cuồng Bạo: tìm tab theo chữ "BOSS Cuồng Bạo" thay vì hình boss — mùa mới (chó ba đầu) đổi hình là bot không
  thấy tab nữa. Ảnh mẫu từng mùa vẫn giữ làm cách thứ hai (thêm mẫu mùa này).
- BOSS Cuồng Bạo: giờ boss mở tính bằng giờ máy − 9 tiếng (0 / 6 / 12 / 18h giờ Tận Thế = 3 / 9 / 15 / 21h giờ máy),
  không còn đọc đồng hồ trong game bằng OCR (hay đọc sai nên phải mở trang thử lại mỗi 2 giờ).

## [3.14.0] — 2026-12-13

### Thêm
- **Quà hằng ngày** (thẻ mới trong nhóm Sự kiện, mặc định tắt): cứ mỗi N phút (mặc định 120) bot lần lượt mở các bảng
  và chỉ bấm nút nhận miễn phí, xong thì về bản đồ. Kho Báu vẫn ưu tiên số 1 — có máy bay là bỏ dở. Từng mục bật / tắt
  riêng:
  - **Nhiệm vụ**: Nhận nhanh + nút Nhận xanh ở Nhiệm vụ ngày và Nhiệm vụ chính (kèm rương mốc điểm).
  - **Thư**: Nhận tất cả ở mọi tab có chấm đỏ.
  - **VIP**: quà miễn phí mỗi ngày, điểm Đặc Quyền đăng nhập, ô "Miễn phí" trong Shop VIP (Đặc Quyền, Giờ Vàng). Bấm ô
    shop là mua ngay nên bot chỉ bấm ô có chữ "Miễn phí"; không bấm nút làm mới shop.
  - **Thưởng chiến đấu**: vé cạnh nút 🔍 → Nhận nhanh.
  - **Sự kiện**: Sự Kiện Nổi Bật và Sự Kiện — tab có số đỏ → nút Nhận / Nhận nhanh màu xanh (nút xám bỏ qua). Lượt quay
    miễn phí chưa làm.
  - **Quà Liên Minh**: Nhận nhanh tab Thường, Nhận từng cái tab Hiếm (không đụng nút xoá).
  - **Thám Hiểm** (hòm cạnh Trụ Sở): đọc giờ treo máy, đủ số giờ cài đặt (mặc định 6, tối đa 8) mới Thu nhận; không bấm
    Thăm Dò Nhanh.

### Sửa
- **Kho Báu qua mạng không còn tự chuyển sang canh đồng hồ màn hình**: máy chủ chỉ gửi lại kho báu khi có xe tới đào
  hoặc camera đổi chỗ, nên kho báu xa / chưa có xe thì tới Phase C đã quá 20 giây không có gói tin mới → bot bỏ kiểu
  mạng, canh đồng hồ màn hình (thông báo kiểu cũ "Kho Báu còn …") và thua (14/12 11:12). Nay Phase C dùng lại kho báu
  Phase B đã khớp qua mạng; chưa có gói tin nào thì vẫn chờ ở kiểu mạng (tối đa 5 phút) khi bộ đọc mạng còn chạy.

## [3.13.0] — 2026-12-12

### Thêm
- **Nhiệm vụ treo thưởng qua mạng** (game PC, khi đọc được gói tin game): bot thu nhỏ bản đồ tới mức máy chủ gửi vùng
  rộng nhất (70 × 140 ô), quét hết server theo 8 dải ngang (~12–15 phút thay vì ~2 giờ quét từng màn), lấy danh sách
  mọi treo thưởng đã xong (chỉ loại này cướp được), xếp hạng theo cài đặt rồi nhảy toạ độ thẳng tới cái tốt nhất. Màu đọc
  từ mã nhiệm vụ (xanh / tím / cam / cam có sao). **Treo thưởng cam giờ tìm được** — chúng không hiện icon trên bản đồ
  chiến lược nên cách quét màn hình cũ không bao giờ thấy. Thưởng chỉ phụ thuộc mã nhiệm vụ, nên mỗi mã chỉ mở popup
  một lần để học (lưu `bounty_codes.json`), lần sau lọc ngay trên danh sách. Có kho báu thì bỏ dở, lượt sau quét tiếp.
  LDPlayer / không có dữ liệu mạng → cách quét màn hình cũ.
- Treo thưởng: nhận ra *Rương bạc* (ô nền xanh) — trước báo "Ô lạ".

### Sửa
- Treo thưởng: số một chữ số trong ô thưởng hay đọc sai (rương **9** ra 5 / 6; **4** không đọc được, sổ tím 4 trên nền
  tím nhạt) — giờ đọc đúng.

## [3.12.0] — 2026-12-11

### Thêm
- Kho Báu (chế độ *Đào + giành hòm*, game PC): **tiếp viện qua mạng**. Biết toạ độ X:Y kho báu rồi thì bot bấm Trụ Sở →
  Thế Giới (nhận ra nhà mình qua tâm camera máy chủ gửi), thu nhỏ ra bản đồ chiến lược để máy chủ gửi toạ độ cả cụm
  liên minh, chọn nhà đồng minh gần kho báu nhất (đúng tới từng ô), nhảy toạ độ tới đó → *Tiếp viện* → *Hành Quân*; máy
  chủ xác nhận xe đã đi thì nhảy ngay về toạ độ kho báu, chờ máy chủ báo xe đã tới nhà đồng minh rồi kéo xe vào máy bay.
  Chỉ tiếp viện khi nhà đồng minh gần kho báu hơn nhà mình ít nhất 15 ô — chênh ít thì không bù được thời gian thao tác,
  đào thẳng như cũ. Thử trên game với mỏ thay kho báu: Trạm Điện cách nhà 55 ô, qua nhà đồng minh cách 31 ô → xe tới sau
  ~136 s (đi thẳng ~167 s). Không có dữ liệu mạng → cách cũ.

### Sửa
- Kho Báu (game PC): phóng to máy bay lúc canh giờ không còn bỏ cuộc sau một nấc lăn bị nuốt (11/12 19:46: app vừa mở
  lại, game vừa được đưa lên trước, "lăn chuột không phóng to được" → cả lượt canh ở mức thường). Nấc đầu không ăn thì
  lăn thêm; hỏng thì thử lại tối đa 3 lần, cách 8 s.

## [3.11.0] — 2026-12-11

### Thêm
- **Farm** (thẻ *Đào tài nguyên*, chỉ game PC): bật lên thì bot chỉ đi đào (kèm chữa trị, hỗ trợ liên minh, nhận thưởng chiến đấu), không săn Kho Báu. Mọi xe đã đi đào thì **tắt game**, mở lại đúng lúc xe đầu tiên về thành + 5 phút (chỉnh được), rồi gửi xe đi tiếp. Giờ xe về đọc qua mạng: giờ tới mỏ + giờ đào xong + đường về (thử trên dữ liệu ngày 10–11/12: lệch 2–13 giây); không có mạng thì đọc đồng hồ dưới ảnh xe. Xe còn đang chạy tới mỏ, hoặc xe về trong vòng 10 phút, thì ở lại trong game chờ; tối đa 8 tiếng thì mở lại kiểm tra. Báo Telegram / Zalo mỗi lần tắt game.
- **Đi tới kho báu bằng toạ độ X:Y** (bảng 🔍: # server / X / Y, đo trên game PC — khoảng 11 giây, tới đúng ô). Dùng khi chuyển sang kho báu khác, đi kho báu kế tiếp sau khi giành hòm và quay lại khi lạc; máy chủ gửi đúng kho báu đó mới tính là đã tới, không được thì dùng thẻ máy bay trong chat như cũ.
- **Phát hiện sớm bằng toạ độ:** đồng minh kéo xe tới một toạ độ lạ thì bot nhảy thẳng tới đó xem có kho báu không (trước: mở chat đoán thẻ mới nhất).

### Sửa
- Nhảy toạ độ: game khựng làm bảng 🔍 mở chậm (> 4 giây) thì chờ thêm thay vì bỏ cuộc; cú bấm 🔍 bị nuốt thì bấm lại; hỏng thì tự đóng bảng 🔍 (11/12 13:12 bảng 🔍 nằm che màn hình 70 giây, đúng lúc có kho báu ở toạ độ bot định nhảy tới).

## [3.10.0] — 2026-12-11

### Thêm
- **Kho Báu dùng dữ liệu mạng làm chính, màn hình làm dự phòng** (cần chạy AutoLastZ bằng quyền Administrator, chỉ đọc gói tin — không gửi gì):
  - **Giờ nổ chính xác:** máy chủ gửi số xe đang đào và tiến độ mỗi khi có xe tới / rời — bot tính được lúc rương nổ (khớp thực tế trong khoảng 0,01–0,1 giây). Không còn mở đồng hồ, đọc OCR hay đoán giờ.
  - **Giành hòm:** bấm từ 2 giây trước giờ nổ, dừng ngay khi máy chủ báo giành được hoặc hết hòm, muộn nhất 3 giây sau giờ nổ. Màn Kho Báu ẩn ô "Bắt đầu bấm khi còn / Bấm thêm sau khi hết giờ" khi đang dùng giờ qua mạng.
  - **Kết quả thắng / thua** lấy từ phản hồi của máy chủ — không cần mở chat đọc popup Chi Tiết.
  - **Phase B:** xác nhận đội của mình đã xuất phát tới đúng kho báu.
  - **Nhiều kho báu cùng lúc:** mỗi kho báu một thông báo (đánh số "Kho báu 1/2", có loại, toạ độ, chủ, giờ nổ). Bot đi kho báu nổ trước, xong thì sang kho báu tiếp theo; hai kho báu nổ cách nhau dưới 20 giây (không kịp chuyển) thì giành cái **rank cao hơn** (Kim cương = Mỏ lết vàng = Huy hiệu > Vivian > Tài nguyên = Tăng tốc), bằng rank thì cái nổ trước.
  - **Báo giờ nổ** qua Telegram / Zalo khi còn ≤ 3 phút.
  - **Phát hiện sớm:** đồng minh kéo xe tới một toạ độ lạ thì bot mở chat xem có thẻ máy bay mới (ghim chat có thể đã bị tin khác che).
  - Không báo máy bay đã nổ rương và kho báu của liên minh khác.

### Sửa
- Thông báo kho báu qua mạng ghi "Đã đào: n người" sai (đó là danh sách người đã giành hòm) — nay là số xe đang đào.

## [3.9.1] — 2026-12-10

### Sửa
- **Cập nhật bị cài dở** trên máy chạy AutoLastZ bằng quyền Administrator: driver đọc gói tin (WinDivert, có từ 3.8.0) đang chạy nên bộ cài không ghi đè được file của nó và dừng giữa chừng mà không báo — phần còn lại (mẫu ảnh, pipeline…) vẫn là bản cũ. Hậu quả ở 3.9.0: Người Sói / Succubus không nhận ra ("không thấy ô … trong bảng 🔍"). Bộ cài giờ bỏ qua file driver đã có, cài 3.9.1 là đủ file.

## [3.9.0] — 2026-12-10

### Đổi
- Mùa Giải: 4 thẻ Khủng Long Nhanh / Khủng Long Kiếm / Zombie / Zombie Khổng Lồ gộp thành **1 thẻ "Quái mùa giải"**, bên trong chia **tab theo mùa**: **Mùa 1** (Zombie, Zombie Khổng Lồ), **Mùa 3** (Khủng Long Nhanh, Khủng Long Kiếm). Chỉ đánh quái của một mùa (tab có ● là mùa đang đánh); trong mùa bật một hoặc cả hai loại (cấp, số lần, lịch riêng từng loại như cũ). Bật quái ở mùa khác thì mùa cũ tự tắt, cài đặt vẫn giữ. Config cũ tự chuyển: đang bật loại nào thì giữ mùa đó (bật cả hai thì giữ Mùa 3).

### Thêm
- Quái mùa giải — **Mùa 4**: **Người Sói** (Công, đánh một mình, 8 thể lực) và **Succubus** (Tổ Đội, 16 thể lực). Đo trên game PC; LDPlayer chưa thử.

### Sửa
- Thông báo kho báu qua mạng trên Zalo: bỏ dạng danh sách (bị thụt vào, dòng cách xa), giờ mỗi ý một dòng.

## [3.8.1] — 2026-12-10

### Sửa
- Kho Báu — bấm máy bay xong mà **chưa có đồng hồ** (xe đào chưa tới): trước đây sau 25 giây bot bỏ về tìm lại từ đầu, kho báu xa thì đi lạc rồi mất luôn. Giờ bot **đứng ở máy bay chờ đồng hồ** tối đa 5 phút (`khobau.wait_clock_sec`), không bấm chỗ khác, chỉ khoảng 10 giây bấm lại máy bay (hoặc Kính lúp) một lần xem đồng hồ ra chưa.
- Lạc khỏi máy bay (lúc chờ, hoặc mất đồng hồ rồi không thấy máy bay): bot **quay lại đúng toạ độ X:Y của kho báu** (đọc qua mạng, cần chạy quyền Administrator) bằng ô # / X / Y trong bảng 🔍; không biết toạ độ hoặc nhảy không được thì đi qua thẻ máy bay trong chat như cũ. Tiếp viện hỏng cũng quay lại theo cách này.
- Kho báu qua mạng không báo gì trên một số máy: bot chỉ nghe cổng 8930–8949, nhưng mỗi máy chủ game dùng cổng khác (vd. 8665). Giờ bot **tự dò đúng IP:cổng máy chủ mà game đang kết nối** và chỉ nghe kết nối đó; game đổi máy chủ hoặc kết nối lại thì khoảng 30 giây sau bot nghe chỗ mới (`khobau.netwatch.ports` = `auto`, vẫn ghi tay được).
- Kho báu qua mạng **bắt đầu nghe ngay khi mở AutoLastZ**, không chờ Start. Đứng sẵn ở kho báu rồi mới bấm Start thì lúc Start bot báo bù máy bay đã thấy (trong 10 phút, chưa hết hạn).
- Thông báo kho báu qua mạng trên **Zalo** được định dạng lại (in đậm, xuống dòng): loại rương + hạng, toạ độ `#server X Y`, chủ máy bay, giờ xuất hiện, số người đã đào. Telegram vẫn gửi chữ thường.

## [3.8.0] — 2026-12-08

### Thêm
- Kho Báu — **đọc thông tin máy bay qua mạng**: khi camera nhìn tới máy bay kho báu (vd. sau khi bot bấm thẻ máy bay trong chat), app đọc từ gói tin game loại rương (Tài nguyên / Tăng tốc / Kim cương / Mỏ lết vàng / Vivian / Huy hiệu) và hạng, chủ máy bay + liên minh, toạ độ, server, giờ máy bay xuất hiện, số người đã đào, ghi vào log và báo Telegram / Zalo. Chỉ đọc bản sao gói tin (WinDivert chế độ SNIFF), không gửi hay sửa gói nào, không tự quét bản đồ — nên không biết sớm hơn thẻ chat. **Cần chạy AutoLastZ bằng quyền Administrator** (chuột phải → Run as administrator); không có quyền thì log ghi lý do và các việc khác chạy bình thường. Cấu hình `khobau.netwatch` trong config (chưa có trên app): `notify_chests` chỉ báo loại chọn, `max_age_min` (30) bỏ qua máy bay cũ.

## [3.7.0] — 2026-12-02

### Đổi
- Kho Báu — canh giờ: bot bấm máy bay (có nút Kính lúp thì bấm Kính lúp) rồi **chờ đồng hồ hiện**. Khi mở đồng hồ, bot không còn bấm ra ngoài bản đồ hay bấm cạnh Kim cương nữa. Những cú bấm đó làm camera dời đi và lạc mất kho báu. Nếu cú bấm mở nhầm popup khác thì bot đóng bằng ESC.
- Đã thấy đồng hồ (và còn hơn khoảng 15 giây trước lúc bấm) thì bot **phóng to hết cỡ quanh máy bay**: game PC lăn chuột ngay tại máy bay, LDPlayer xoè 2 ngón. Sau đó bot chỉ đọc giờ. Lúc giành hòm, bot bấm giữa thân máy bay to. Bấm xong thì thu nhỏ lại như cũ. Nếu phóng to làm mất đồng hồ, bot thu nhỏ lại và kho báu đó canh giờ ở mức thường. Tắt được bằng `khobau.zoom_clock = false` trong config. Chưa thử trên kho báu thật: lần đầu bot lưu ảnh `khobau_zoomed`.

### Sửa
- Kho Báu (game PC): tiếp viện hỏng thì không quay lại được máy bay nên bỏ luôn bước đào, kho báu bị lỡ. Giờ khi tiếp viện hỏng, bot về bản đồ thế giới. Nếu không thấy máy bay, bot bấm thẻ máy bay trong chat để quay lại, rồi mở popup và đào cách cũ. Kho báu đó không thử tiếp viện lại trong 10 phút (trước đây thử lại tới 3 lần, mỗi lần mất khoảng 1 phút).
- Bấm trượt nhà đồng minh làm game phóng thẳng vào bản đồ: bot không bấm ESC nữa. Trước đây ESC lúc này làm game hiện hộp "Thoát trò chơi?". Nếu hộp này vẫn hiện, bot tự bấm Hủy.

## [3.6.0] — 2026-11-29

### Thêm
- Kho Báu — **Tiếp viện tăng tốc chạy được trên game PC** (trước chỉ LDPlayer): thu nhỏ / phóng to bằng lăn chuột, kéo bản đồ bằng chuột, kéo ảnh xe từ nhà đồng minh vào máy bay; không thấy vòng chọn thì bấm chuột phải để huỷ kéo (không để xe đóng trại giữa đường). Bước thả xe vào máy bay trên PC mới thử với nhà đồng minh, chưa thử trên kho báu thật — không thả được thì tự đào cách cũ.

## [3.5.0] — 2026-11-29

### Thêm
- Kho Báu — **Bàn tay vàng (game PC, thử nghiệm, mặc định tắt)**: lúc giành hòm, bấm bằng LastZHook.dll (của Zomobots) nạp vào game đang chạy, nhanh hơn nhiều so với giới hạn ~7 cú/giây của cách bấm cũ. Chọn cách bấm TAP (nhấn/nhả liền) hoặc CLICK (giữ như Zomobots), nhịp bấm và thời gian giữ mỗi cú, gom chung trong mục Bàn tay vàng ở tab Kho Báu. Game nhận tối đa một cú mỗi khung hình. Không sửa file nào của game; chỉ bật lúc giành hòm, lỗi thì tự bấm cách cũ; từ lượt kho báu thứ hai không còn báo nhầm "không thấy pipe" rồi bấm cách cũ; DLL được chép ra `%LOCALAPPDATA%\AutoLastZ\hook` rồi mới nạp, nên cài bản mới khi game đang mở không còn lỗi "DeleteFile failed; code 5" ở msvcp140.dll. LDPlayer không dùng được. Lưu ý: chống gian lận của game có thể phát hiện DLL lạ.

### Đổi
- Kho Báu: bỏ kiểu bấm "Muộn mà dày" — chỉ còn bấm liên tục từ lúc còn N giây (config cũ đang chọn kiểu này tự đổi về).

## [3.4.1] — 2026-11-27

### Sửa
- Đào tài nguyên / Kim cương: xe thuê đã hết hạn (ô khoá vé Z cuối cột xe) không còn bị tính là xe dùng được. Trước đó game vẫn ghi `0/4` khi chỉ còn 3 xe, bot tưởng xe 4 rảnh, chọn xe 4 không được rồi cứ vài phút lại đi quét kim cương.

## [3.4.0] — 2026-11-27

### Thêm
- **Kho Báu — tiếp viện tăng tốc (chế độ *Đào + giành hòm*, LDPlayer).** Xe đi tiếp viện chạy nhanh hơn xe đi đào, nên
  khi thấy kho báu bot: thu nhỏ sang bản đồ chiến lược → bấm nhà đồng minh (xanh dương) gần máy bay nhất → *Tiếp viện* →
  *Hành Quân* (xe rảnh ở nhà game chọn sẵn) → quay lại máy bay, phóng to hết mức → chờ ảnh xe ở cột phải có huy hiệu
  tháp xanh dương (đã tới nhà đồng minh) → nhấn giữ ảnh xe, kéo vào mũi / thân máy bay, thấy vòng chọn xanh lá thì thả —
  xe đi đào luôn. Không có xe ở nhà, nhà mình gần kho báu hơn, không có nhà đồng minh nào nhận tiếp viện, hay bước nào
  không làm được thì đào cách cũ. Bật / tắt: Kho Báu → *Tiếp viện tăng tốc* (mặc định bật).
  Kho báu ở xa cụm liên minh (bản đồ chiến lược không thấy nhà nào): thu nhỏ tiếp sang bản đồ lãnh thổ, tìm cụm nhà
  đồng minh gần máy bay, phóng to vào đó và chọn nhà rìa cụm phía máy bay.
- **Kho Báu: thẻ máy bay bị tin nhắn mới đẩy lên thì vuốt chat tìm tới 8 lần** (trước 3).
- **Tin nhắn khi giành được hòm: nhiều câu, gửi ngẫu nhiên.** Nhập nhiều nội dung cách nhau bằng dấu `;` (vd
  `cam on;thanks;ty`), mỗi lần bot gửi một câu chọn ngẫu nhiên (cả nút *Gửi thử*). Tối đa 500 ký tự.

## [3.3.0] — 2026-11-25

### Thêm
- **Tự tắt mở lại game khi treo / tắt / không thấy game — cả PC và LDPlayer.** Cài đặt → Game → *Tự tắt mở lại game khi
  treo / tắt* (mặc định bật) và *Chờ trước khi tắt mở lại* N phút (mặc định 5). Lần 1 tắt mở lại khi sự cố kéo dài N
  phút, lần 2 sau lần 1 là 2N phút, lần 3 sau lần 2 là 3N phút (N = 5: phút 5, 15, 30). Trong lúc chờ mà game tự hết lỗi
  hoặc bạn mở lại tay thì bot chạy tiếp. Sau 3 lần vẫn lỗi thì dừng cửa sổ đó và báo Telegram / Zalo; chạy ổn 30 phút
  thì đếm lại từ lần 1.
  - Game treo = hình đứng yên ≥ 2 phút (hoặc LDPlayer báo game *Không phản hồi*): tắt hẳn game rồi mở lại.
  - PC: mở lại qua launcher *Last Z.exe*, chờ vào bản đồ.
  - LDPlayer: game tắt / văng ra màn hình chính → tắt hẳn game và mở lại từ biểu tượng; LDPlayer tắt hẳn → mở lại máy
    ảo LDPlayer (ldconsole) rồi mở game.

### Đổi
- Bỏ giới hạn cũ "game tắt thì mở lại tối đa 3 lần/giờ, mở ngay" — thay bằng quy tắc chờ ở trên.

### Sửa
- **Kim cương: đi quét bản đồ trong khi các xe được dùng đều đang đào.** Trên LDPlayer ô số xe `2/3` thỉnh thoảng bị
  đọc thành `213` / `13` (dấu / thành số 1, hoặc chụp lúc cột xe đang hiện), bot coi như không biết số xe và vẫn quét
  kim cương hơn 10 phút. Nay đọc được cả `213`, đọc lỗi thì chụp lại tối đa 2 lần; vẫn không đọc được thì không quét kim
  cương (các loại tài nguyên khác vẫn thử 1 lượt như cũ).

## [3.2.1] — 2026-11-20

### Đổi
- **Kho Báu: không có xe đông thì bấm giữa thân máy bay.** Chỉ né sang đầu / đuôi máy bay khi có nhiều xe đang kéo tới;
  không có xe hoặc chỉ lẻ tẻ thì bấm thẳng vào giữa thân như cũ.

### Thêm
- **Nhiệm vụ treo thưởng → Cướp: thông báo khi cướp được.** Chọn kênh trong phần Cướp: *Báo qua Telegram* (nội dung +
  ảnh màn nhận thưởng) và / hoặc *Báo qua Zalo* (chỉ nội dung). Tin gồm server, các phần thưởng đã cướp và lần thứ mấy
  trong ngày. Cần điền bot token + chat id ở Cài đặt.

### Sửa
- **Treo thưởng: mở bản đồ xong lại về Trụ Sở, không đi tìm.** Nhãn *18+ Chơi quá 180 phút…* của game che chữ
  *Chiến Khu* ở góc trên-trái, bot đọc nhầm ra server 18 và bỏ lượt. Nay chỉ nhận số server 3–4 chữ số và đọc lại phần
  không bị nhãn che.
- **Treo thưởng: không thấy nút tìm toạ độ** khi dải thông báo màu cam chạy chữ đè lên nút kính lúp — thêm mẫu nửa dưới
  của nút.

## [3.2.0] — 2026-11-18

### Thêm
- **Nhiệm vụ treo thưởng → Cướp** (thẻ mới trong *Tính năng*, mặc định tắt, cần gói có tính năng *Nhiệm vụ treo thưởng*).
  Bot **quét hết bản đồ** từng server (toạ độ 1–999): từ góc trên-trái, trái sang phải, trên xuống dưới — đầu mỗi hàng
  mở 🔍 nhập **#** / **X** / **Y** để tới đúng toạ độ, thu nhỏ về bản đồ chiến khu rồi kéo dần sang phải; nhớ chỗ đang quét
  để lượt sau quét tiếp (kể cả sau khi tắt app). Một server mất khoảng 1,5–2 giờ. Server nhập một cái `549` hoặc khoảng
  `540-555`, đi lần lượt. Tìm treo thưởng theo màu đã chọn (cam → tím → xanh). Bấm từng cái, đọc phần thưởng (rương,
  sổ kỹ năng — kèm màu, bản vẽ, EXP) và chỉ **Cướp Bóc** khi đạt điều kiện đã chọn (vd *Rương ≥ 15*). Cướp Bóc nhận thưởng
  ngay, không cần xe. Cái đã hết lượt cướp thì bỏ qua. Tối đa 5 lần mỗi ngày (theo ngày của máy tính).
  Ô **Server không cướp** (vd `565,566` — server của mình, của người quen; để trống = cướp mọi server đã nhập).
  Ở bản đồ chiến khu game ẩn chat nên bot không thấy máy bay Kho Báu: mỗi lượt chỉ quét tối đa 60 giây (chỉnh được) rồi
  về Trụ Sở xem chat — có máy bay thì làm Kho Báu trước, lượt sau quét tiếp chỗ cũ.
  *Nhiệm vụ cá nhân* và *Nhiệm vụ đồng minh* sẽ có sau.

## [3.1.0] — 2026-11-18

### Thêm
- **Thẻ Chiến đấu** trong *Tính năng* (mặc định tắt, cần gói có tính năng *Chiến đấu*), bên trong có hai việc bật/tắt riêng.
  Chỉ chạy lúc rảnh ở bản đồ thế giới; Kho Báu vẫn ưu tiên số 1.
  - **Hỗ trợ Liên Minh**: khi đồng minh xin hỗ trợ (xây, nghiên cứu, chữa trị), cột phải bản đồ hiện icon bắt tay nền vàng;
    bot bấm icon đó để hỗ trợ tất cả cùng lúc — không tốn gì, không mở bảng nào. Kiểm tra mỗi 15 giây (5–600).
  - **Chủ động tổ đội**: khi icon đầu lâu đỏ cạnh 🔍 có số (Liên Minh có tổ đội còn chỗ), bot mở *Chi Tiết Tổ Đội*, bấm
    nút + của tổ đội trên cùng, chọn xe rảnh (chọn được xe nào — để trống = mọi xe) rồi Hành Quân. Icon không có số = hết
    chỗ, bỏ qua. Hết thể lực thì nghỉ 10 phút, không bao giờ bấm *Bổ sung Nhiên Liệu*. Kiểm tra mỗi 30 giây (10–600).

### Sửa
- **LDPlayer: đọc được thể lực trong popup Hành Quân.** Trên LDPlayer số thể lực nằm sát mép phải, ngoài vùng đọc cũ nên
  BOSS / Mùa Giải ghi "thể lực ?" và không giữ được mức thể lực tối thiểu.

## [3.0.3] — 2026-11-18

### Thêm
- **Kho Báu: điểm bấm né hướng xe kéo tới** (Cài đặt Kho Báu → *Điểm bấm*, mặc định *Né hướng xe*). Sát giờ xe của đồng
  minh đứng đè lên tâm trực thăng nên bấm giữa máy bay hay trúng xe. Giờ bot nhìn các mũi tên đường hành quân quanh trực
  thăng (mũi tên và dải đường đi) để biết xe đang tới từ phía nào, rồi bấm **đầu** (kính buồng lái) hoặc **đuôi** (cần đuôi)
  máy bay — chọn bên ngược với xe; không bao giờ bấm dưới tâm (nút Thăm Dò / Trở về) hay ra ngoài vùng máy bay. Xe tới từ nhiều phía (hoặc
  không thấy xe) thì bấm vài cú ở đầu rồi vài cú ở đuôi, nghỉ một chút khi đổi chỗ (đổi chỗ từng cú thì game gộp hai cú
  thành một cú kéo, bản đồ trượt). Cứ 2 giây bot chụp lại: tìm lại máy bay — bản đồ có trượt thì bấm theo vị trí mới — và
  xem lại hướng xe. Popup Kho Báu đang mở không còn bị tính nhầm là xe tới. Chọn *Giữa máy bay (cũ)* để bấm như trước.

### Sửa
- **Chữa trị: theo giao diện Bệnh Viện mới.** Game bỏ nút −/+ ở từng loại lính, chỉ còn thanh trượt và ô số, nên bot
  không tìm được hàng lính để đặt số lính chữa (*Số lính chữa mỗi lượt*) và bỏ lượt chữa. Giờ bot tìm hàng theo nút kéo
  của thanh trượt, gõ số vào ô bên phải rồi đọc lại; đọc được cả dòng *Đơn vị chịu ST* ở vị trí mới. Giao diện cũ vẫn chạy.
- **Kho Báu: không còn nhầm popup Thực Phẩm Liên Minh / BOSS Cuồng Bạo là popup Kho Báu.** Các popup này cũng có đồng hồ và
  nút sao / chia sẻ (16/11 19:48: bot báo "Kho Báu còn 17:26:10" rồi ngồi canh mãi). Giờ chỉ popup có **ảnh trực thăng ở
  đầu popup** mới được coi là Kho Báu; popup khác thì bot đóng lại và làm việc thường, không báo.

## [3.0.1] — 2026-11-11

### Sửa
- **Kho Báu: trở lại kiểu bấm sớm (bấm liên tục từ "Bắt đầu bấm khi còn" tới quá mốc 0).** Kiểu "muộn mà dày" của 3.0.0
  ước tính mốc 0 trễ ~2 giây trên LDPlayer (11/11 18:57: hòm đã bị lấy trước cú bấm đầu tiên). Ai đang để "muộn mà dày"
  được tự chuyển về "Bấm sớm" một lần; vẫn chọn lại được (ghi là thử nghiệm).
- **Kho Báu: không còn kéo bản đồ khi tìm hòm / kết quả.** Bot chỉ vuốt danh sách chat khi chắc chắn đang ở màn chat;
  bước tìm hòm sau khi giành mở chat Liên Minh có kiểm tra (bấm lại khi game nuốt cú bấm), không mở được thì bỏ qua.

## [3.0.0] — 2026-11-11

### Thêm
- **Chạy trên LDPlayer (thử nghiệm).** Bot tự dò LDPlayer 9 đang chạy và điều khiển Last Z bản Android qua ADB (bật
  *ADB debugging* trong cài đặt LDPlayer, màn dọc 720×1280). Máy LDPlayer hiện trong danh sách cửa sổ như một cửa sổ
  game (bỏ chọn cửa sổ PC nếu chỉ chạy LDPlayer); tắt ở Cài đặt → Game → *Chạy trên LDPlayer*, *Địa chỉ ADB* để trống
  = tự dò. Ảnh mẫu và toạ độ của bản PC được dùng lại (ảnh LDPlayer
  được ghép thành khung 720×950 kiểu PC). Chạm qua ADB không bị giới hạn theo khung hình như bản PC (game Android chạy
  ~60 fps), bot chạy được cả khi cửa sổ LDPlayer thu nhỏ hay ngắt Remote Desktop. Chưa hỗ trợ: tự mở game, gõ tin
  chat tiếng Việt có dấu; Kim cương thu nhỏ bản đồ bằng chụm hai ngón (chưa kiểm chứng).

### Thay đổi
- **Giành hòm Kho Báu kiểu "muộn mà dày"** (mặc định, Kho Báu → *Kiểu bấm*). Trước đây bot bấm liên tục từ lúc còn
  N giây — hàng trăm cú vào trực thăng trước khi hòm có, mỗi cú có thể là một yêu cầu lên máy chủ, nên lúc hòm hiện
  lệnh mở hòm phải xếp hàng sau chúng. Giờ từ lúc còn N giây bot chỉ đọc đồng hồ thật dày để chốt mốc 0 (sai số
  ~0,2 giây), không làm việc gì khác, rồi bắt đầu bấm từ *Bấm trước mốc 0* (mặc định 1 giây, cộng 1 giây trừ hao vì
  đồng hồ làm tròn), bấm dày đúng một điểm tới *Bấm thêm sau khi hết giờ* (mặc định 3 giây). Kiểu cũ vẫn chọn được.
- **LDPlayer — cú bấm tự chỉnh theo tốc độ game** (Cài đặt → Game → *Tự chỉnh theo tốc độ game*, mặc định bật): lúc
  giành hòm bot đo số khung hình/giây của game mỗi 1,5 giây; game giật thì tự giãn nghỉ ≥ 3 khung, giữ ≥ 1 khung, không
  bao giờ nhanh hơn cài đặt. *Thử bấm 3 giây* cũng dùng cách này.
- **LDPlayer — đo đạc lúc giành hòm** (ghi vào nhật ký): ping tới máy chủ game, tốc độ khung hình, mốc giờ có mili
  giây (bắt đầu / ngừng bấm, đồng hồ biến mất) và video `debug/khobau_spam_*.mp4` có chấm chỗ chạm (*Quay video lúc
  giành hòm*, cần license chế độ phát triển) — để biết thua do mạng hay do cú bấm.
- **Bảng bố cục theo loại máy.** Mọi điểm bấm / kéo theo toạ độ cố định (bấm ra ngoài, ô xe trong popup, tâm màn, ô
  nhập chat…) gom về một bảng, có bản PC và bản LDPlayer. Các cú bấm ra ngoài để đóng popup *Hành Quân*, bảng 🔍, popup
  mỏ giờ kiểm tra lại là popup đã đóng, chưa đóng thì thử điểm khác; bảng tăng cấp (Xây dựng) không đóng bằng nút X thì
  dùng ESC. Kim cương trên LDPlayer: mẫu icon riêng (bản đồ chiến lược LDPlayer to hơn PC 1.2 lần — mẫu PC không
  nhận ra mỏ nào), kéo bản đồ và nhận icon chỉ ở dải giữa màn để tính khoảng cách đúng.

- **Bộ ảnh kiểm tra hồi quy** (`python -m autolastz regress`): 23 màn PC + LDPlayer, mỗi màn ghi rõ bộ nhận diện phải
  thấy / không được thấy — chạy trước mỗi bản build để sửa mẫu ảnh không làm hỏng chỗ khác.

### Sửa
- **LDPlayer — ảnh gửi Telegram / Zalo** là ảnh màn hình LDPlayer thật, không còn ảnh ghép bị lặp dải (trông như bể).
- **LDPlayer — chỉnh được cú bấm**: Cài đặt → Game có *số ngón* (luân phiên, không chạm cùng lúc), *giữ mỗi cú* và *nghỉ
  giữa hai cú*; đổi xong bấm *Thử bấm 3 giây* là thử ngay.
- **LDPlayer — cú bấm bị "dính"** (game gộp nhiều cú thành một): đo từng khung video thì nguyên nhân là ngón nhấc lên
  quá ngắn — nghỉ 20 ms game không nhận cú nào, 30 ms nhận ~40 %, 50 ms ~90 %, 60 ms gần đủ; độ lệch điểm bấm và thời
  gian giữ không ảnh hưởng. Nghỉ mặc định giờ là 60 ms, tối thiểu 50 ms (~11 cú được nhận mỗi giây, trước đây 24 cú/giây
  nhưng gần như không cú nào ăn).
- **LDPlayer — Radar không mở được**: nút '?' nhận ra màn radar nằm sát mép trái trên LDPlayer (PC lệch vào trong), bot
  không nhận ra đã vào radar nên bỏ cuộc mỗi lượt. Giờ tìm cả vùng đó.
- **LDPlayer — gửi tin chat liên minh**: bot gõ chữ 3 lần ("tytyty") rồi không bấm gửi. Thanh chat trên LDPlayer rộng
  tới mép phải nên nút gửi nằm ngoài vùng bot tìm; giờ tìm cả vùng đó, và nếu phải gõ lại thì xoá chữ cũ trước.
- **Kết quả Kho Báu**: bấm thẻ kết quả không mở popup Chi Tiết thì bấm lại một lần.
- **Sau Kho Báu bấm lung tung trên bản đồ**: bước kiểm tra hòm tưởng đang ở màn chat (nút Quay lại của màn chat vừa đóng)
  rồi bấm vị trí tab chat lên bản đồ, mở menu ô đất. Giờ chỉ bấm tab khi đang thật sự ở màn chat.
- **Đào tài nguyên** kiểm tra khung vàng quanh xe vừa chọn trong popup *Hành Quân* (như BOSS); chưa chọn được thì bấm
  lại một lần rồi bỏ lượt, không còn gửi nhầm xe game chọn sẵn (xe 1) khi chỉ cho dùng các xe cuối.

## [2.23.0] — 2026-11-02

### Thêm
- **Xây dựng — tự tăng cấp công trình trong Trụ Sở.** Thẻ *Xây dựng* (tab Chữa trị ở giao diện cũ): mỗi *Kiểm tra mỗi*
  (mặc định 10 phút) bot về Trụ Sở xem icon mũ công nhân; còn người rảnh (chấm đỏ / số *x/y*) thì bấm mũ → *Xây dựng* →
  game chọn công trình → *Tăng Cấp*. Nút *Hoàn thành ngay* **màu xanh lá** (miễn phí) thì bấm luôn và lặp tới khi hết
  miễn phí; sau đó bấm *Tăng Cấp* (chỉ khi mọi dòng *Nhu cầu* có ✓), bấm icon bắt tay xin Liên Minh hỗ trợ, rồi bấm
  bong bóng tăng tốc miễn phí (tròn xanh lá, mũi tên vàng) trên đầu công trình khi nó hiện. Mỗi lần vào Trụ Sở bot
  cũng bấm mọi bong bóng bắt tay / tăng tốc miễn phí đang thấy (cả công trình bạn tự xây), và mở bảng *Công Nhân Kiến
  Trúc* bấm nút xanh lá *Hoàn thành ngay* của công trình đã xuống mức miễn phí sau khi đồng minh hỗ trợ (kể cả khi công
  trình nằm ngoài màn hình, kể cả khi hết công nhân rảnh). Tuỳ chọn *Báo Telegram /
  Zalo* (mặc định tắt) gửi tin kèm ảnh mỗi khi tăng cấp. Không
  bao giờ bấm *Hoàn thành ngay* màu vàng (kim cương), *Tăng Tốc* hay *Mua* công nhân. Có ô *Bỏ qua công trình* (tên,
  cách nhau dấu phẩy). Cần mã tính năng `build` trong gói license.

### Sửa
- Tắt Kho Báu (chỉ chạy việc phụ) thì bot không còn *Trụ Sở → Thế Giới* khoảng 30 giây một lần: lúc đó làm mới góc
  nhìn chỉ theo thời gian (150 giây), vì vòng rảnh không canh trực thăng rất ngắn.

## [2.22.0] — 2026-11-01

### Thêm
- **Radar: tự thả kho báu từ máy bay.** Ô *Nhiệm vụ Radar → Thả kho báu sau* (giây): sau khi phát hiện máy bay Kho Báu
  trong radar chừng đó giây, bot mở radar, bấm lại ghim máy bay và bấm *Đến* để thả kho báu, rồi báo Telegram / Zalo.
  Để 0 (mặc định) = không thả, chỉ báo như 2.21.0. Tới giờ thả bot mở radar ngay, không chờ *Mở radar mỗi*.

### Sửa
- **Treo ở màn Bệnh Viện** khoảng 1 phút, lặp lại mỗi 2 phút: bấm icon chữa trị xong Bệnh Viện mở chậm (~8 giây), bot
  chỉ chờ 3 giây nên tưởng không mở được và đi làm việc khác; Bệnh Viện mở ra sau đó che bản đồ tới lượt làm mới góc
  nhìn. Giờ bot chờ tới 12 giây, và lúc rảnh gặp Bệnh Viện còn mở thì bấm quay lại ngay.

## [2.21.0] — 2026-11-01

### Thêm
- **Radar: báo máy bay Kho Báu.** Khi mở radar mà thấy ghim cam hình trực thăng (*Khám Phá Kho Báu* — máy bay rơi, có
  thể gọi Đồng Minh cùng khám phá), bot bấm xem thời gian còn lại rồi gửi Telegram / Zalo kèm ảnh, thời gian máy bay còn trong radar và giờ nó biến mất (vd *còn 7:18:33 … mất lúc 17:42*), mỗi máy bay chỉ báo một
  lần. Bot không bấm *Đến*, bạn tự vào thả kho báu. Bật / tắt ở *Nhiệm vụ Radar → Báo máy bay Kho Báu* (mặc định bật;
  cần bật Nhiệm vụ Radar, radar được mở theo *Mở radar mỗi*).

## [2.20.2] — 2026-10-31

### Sửa
- **BOSS Cuồng Bạo** không tìm thấy tab sự kiện: mùa mới đổi ảnh boss trên tab ở dải tab dưới trang Sự Kiện, mẫu cũ chỉ
  còn khớp 0,44–0,54. Thêm mẫu tab mới (đang chọn / không chọn), vẫn giữ mẫu mùa cũ. Màn hình *Công* trên bản đồ không
  đổi (mẫu cũ vẫn khớp 0,997).

## [2.20.1] — 2026-10-30

### Sửa
- Bot kẹt ở bảng **Hành Quân tới "Đất Trống"** và không làm gì được nữa: nhiệm vụ Radar *Giúp Đỡ Đồng Minh* — khi căn
  cứ đồng minh đã dời đi, bấm *Hỗ trợ* mở bảng Hành Quân thay vì hỗ trợ ngay. Bot tưởng đã xong, mở lại radar trong lúc
  bảng che hết màn hình và lặp *Đến → Hỗ trợ* suốt 10 phút. Giờ gặp bảng này bot bấm ra ngoài để đóng (không gửi xe),
  bỏ nhiệm vụ đó và chạy tiếp các việc khác. Bảng Hành Quân còn mở ở bất kỳ đâu (lúc mở radar, mỗi vòng radar, lúc rảnh)
  cũng được đóng và kiểm tra lại là đã đóng.

## [2.20.0] — 2026-10-29

### Mới
- **Chữa trị theo đợt nhỏ** (*Tính năng → Chữa trị thương binh → Số lính mỗi lần chữa*, mặc định **100**): game chọn sẵn
  mọi thương binh nên mỗi lượt chữa mất vài giờ. Giờ trước khi bấm *Chữa Trị*, bot đặt số lính từ loại lính trên cùng
  xuống cho đủ số này (loại trên ít hơn thì lấy thêm ở loại kế tiếp), các loại còn lại để 0. Chữa xong bot nhận lính và
  chữa đợt kế tiếp. Đặt 0 = chữa hết như trước. Không đặt được số (đọc lại ô số sai) thì bỏ lượt, không chữa cả.

## [2.19.1] — 2026-10-28

### Sửa
- *Cập nhật* báo lỗi `SSL: CERTIFICATE_VERIFY_FAILED … unable to get issuer certificate` khi tải bộ cài: github.com vừa
  đổi sang chứng chỉ Sectigo đời mới mà kho chứng chỉ gốc của Windows trên một số máy chưa có. Giờ app để Windows tự
  kiểm tra chứng chỉ (Windows tự tải chứng chỉ gốc còn thiếu), dự phòng bằng bộ chứng chỉ đi kèm app.
  Máy đang ở bản cũ bị lỗi này: mở <https://github.com> một lần bằng Edge rồi bấm *Cập nhật* lại, hoặc tải bộ cài
  về cài đè.

## [2.19.0] — 2026-10-28

### Mới
- **Đặt lịch cho Mùa Giải** (Khủng Long Nhanh / Kiếm, Zombie, Zombie Khổng Lồ): trong màn chi tiết chọn *Cách chạy →
  Theo lịch*, thêm các khung giờ (vd. 02:00 × 15 lần, chọn ngày trong tuần). Tới giờ bot tự tìm và tổ đội đánh đủ số
  lần của khung đó rồi nghỉ tới khung sau. Giờ theo đồng hồ máy tính; AutoLastZ phải đang chạy lúc tới giờ.
  - *Trễ tối đa* (mặc định 60 phút): đúng giờ mà bot đang bận Kho Báu hoặc chưa chạy thì vẫn đánh nếu chưa trễ quá
    mức này, quá thì bỏ khung đó.
  - Tuỳ chọn *Báo Telegram / Zalo* (mặc định tắt): gửi tin khi tới lịch và khi đánh xong mỗi khung.
  - Thẻ tính năng và hàng đợi hiện *chờ lịch 02:00*.
  - Bấm Dừng / Bắt đầu lại giữa khung không đánh lại từ đầu.
- **Đặt lịch cho Bạo Quân Zombie và BOSS Cuồng Bạo** (tab *Sự kiện*): cùng kiểu *Cách chạy → Theo lịch*, mỗi khung
  giờ có số lượt tối đa (Bạo Quân: số lần tổ đội khi sự kiện đang mở; BOSS: số lượt Công, mỗi xe một lượt). Tới giờ BOSS
  mở trang sự kiện ngay, không chờ hẹn mốc 6 giờ. *Trễ tối đa* dùng chung cho hai sự kiện.

## [2.18.3] — 2026-10-27

### Sửa
- Giành được hòm nhưng bot báo *"không giành được"* khi tên mình nằm dưới 5 dòng đầu của popup *Chi Tiết*: giờ bot
  kéo danh sách lên (tối đa 4 lần, dừng khi thấy dòng xanh của mình hoặc đã tới cuối danh sách).
- Tìm thẻ *"đã được khám phá xong"* trong chat: cuộn lên tối đa 10 lần thay vì 3 — khi mọi người chat nhiều, thẻ bị
  đẩy lên cao.

## [2.18.2] — 2026-10-26

### Sửa
- Vẫn báo *"chưa thấy thẻ 'đã được khám phá xong' … (đã cuộn 3 lần)"* dù thẻ có trong chat: trên một số máy chữ trên
  thẻ hiện khác cỡ nên mẫu ảnh không khớp. Giờ không khớp mẫu thì đọc chữ (OCR) tìm *"khám phá xong"* — không phụ
  thuộc cỡ chữ hay chỗ xuống dòng. Không tìm thấy thẻ thì lưu ảnh `khobau_nocard` để kiểm tra.

## [2.18.1] — 2026-10-26

### Sửa
- Giành được hòm nhưng không gửi tin chat: game đổi khung chat (hẹp, ở giữa màn, thêm tab PK) làm chữ trên thẻ
  *"… đã được khám phá xong!"* nhỏ đi nên bot không nhận ra thẻ, không biết mình thắng. Thêm mẫu mới cho thẻ này.
- *Gửi thử* / gửi tin khi giành hòm: soạn xong nhưng không gửi — game nuốt cú bấm nút gửi; giờ bấm lại (tối đa 3 lần,
  chỉ khi vẫn thấy nút gửi) và thử gõ 3 lần thay vì 2.

## [2.18.0] — 2026-10-25

### Mới
- **Xe & thể lực dùng chung** (*Cài đặt → Xe & thể lực dùng chung*, config `limits`):
  - *Giữ xe cho Kho Báu* (mặc định 1, chỉ khi Kho Báu ở chế độ *Đào + giành hòm*): đào, kim cương, Mùa Giải, BOSS,
    Bạo Quân, Radar, mùa giải luôn chừa lại chừng này xe rảnh để Kho Báu gửi đi đào ngay.
  - *Thể lực tối thiểu chung* (mặc định tắt): Mùa Giải, BOSS, Bạo Quân, Radar, cướp mùa giải không tiêu thể lực xuống
    dưới mức này. Bot nhớ lần đọc thể lực gần nhất (10 phút) nên biết thiếu thì bỏ qua luôn, không mở bảng / trang.
  - *Nghỉ việc dài sau Kho Báu* (mặc định 300 giây): kho báu hay đến theo cặp, nên sau mỗi kho báu tạm không quét kim
    cương, radar, trang BOSS; việc ngắn (chữa trị, lì xì, Mùa Giải) vẫn chạy.
- Màn Tổng quan: hàng đợi việc ghi rõ lý do đang chờ (*tạm nghỉ sau Kho Báu 4:12*, *thiếu thể lực (65, giữ lại 60)*,
  *nghỉ kim cương*, *chờ xe (3/3)* — hết xe rảnh thì Mùa Giải / Đào / Radar / Bạo Quân ghi rõ thay vì *đến lượt*).

### Đổi
- Vòng rảnh nhanh hơn: mỗi bộ nhận diện chỉ chạy một lần trên cùng một ảnh chụp (trước đây nút 🔍 được dò tới 8 lần một
  vòng và ô xe được từng việc phụ đọc lại — đọc ô xe mất ~0,27 giây mỗi lần), nên thấy trực thăng sớm hơn.
- Bạo Quân Zombie đọc thể lực trong popup tổ đội (theo mức tối thiểu chung).

### Sửa
- Gửi chat liên minh (*Gửi thử* và tin nhắn khi giành được hòm) báo "không mở được chat": game đôi khi nuốt cú bấm vào
  thanh chat; giờ bấm lại tối đa 3 lần. Cùng cách mở chat dùng cho đọc kết quả Kho Báu, tìm kho báu kế tiếp sau spam,
  Lì xì Liên Minh và Kho Báu mùa giải.
- Bấm Dừng ngay lúc bot đang làm mới góc nhìn (đã bấm Trụ Sở) không còn bỏ game lại ở màn căn cứ — bot bấm nốt Thế Giới.

## [2.17.0] — 2026-10-25

### Mới
- **Giao diện mới** (web nhúng, WebView2 có sẵn trên Windows 10/11) theo bản thiết kế đã duyệt: thanh điều hướng bên
  trái *Tổng quan · Tính năng · Nhật ký · Thu gọn · Cài đặt*.
  - *Tổng quan*: bot **đang làm gì** (vd *Canh giờ Kho Báu* + đồng hồ đếm lùi, *Đang giành hòm*, *Chữa trị thương
    binh*…), xe rảnh, thể lực, cửa sổ game, **hàng đợi việc** (việc nào đến lượt, việc nào *sau m:ss*), số đếm phiên
    này (giành hòm, tổ đội, đào, lì xì) và hoạt động gần đây.
  - *Tính năng*: mỗi việc một thẻ có công tắc, lọc *Đang bật / Đang tắt*; bấm thẻ để chỉnh chi tiết. Gói license không
    có thì thẻ hiện *Cần gói* (xem được, không chỉnh được). Thay đổi **tự lưu ngay**.
  - *Nhật ký*: dòng thời gian có màu theo nhóm, lọc theo loại, ẩn các bước nhỏ (*Bấm …*, *TIME=*), lưu ra file.
  - *Thu gọn*: cửa sổ nhỏ 380×640 luôn nằm trên cùng, để cạnh game.
  - *Cài đặt*: license, game (tự mở game, đường dẫn, chọn cửa sổ), Telegram / Zalo, cách click, công cụ, cập nhật.
- Máy thiếu WebView2 Runtime thì app tự dùng giao diện cũ.
- **Tự xếp cửa sổ**: game bên trái, AutoLastZ bên phải, cạnh nhau ở giữa màn hình chứa game, AutoLastZ cao bằng game
  — không còn đè nhau. Xếp khi mở app, khi thấy cửa sổ game mới, sau khi tự mở game, khi bấm Bắt đầu và khi bật/tắt
  Thu gọn; màn hình hẹp không đủ chỗ thì game sát trái, AutoLastZ sát phải. Có nút *Sắp xếp ngay* và công tắc tắt ở
  *Cài đặt → Game* (`window.arrange`). Nhiều cửa sổ game thì không tự xếp.
- Nút *Mở thư mục debug* chỉ hiện khi license có *Chế độ phát triển* (development).
- **Kim cương gom vào thẻ *Đào tài nguyên*** (là một ô chọn cạnh Gỗ / Lương thực / Điện / Xu Z): dùng chung số xe
  và chu kỳ kiểm tra xe rảnh như trước, chỉ cấp tối thiểu + bán kính là riêng. Gói license không có kim cương thì ô
  đó hiện *cần gói*.

### Sửa
- **BOSS Cuồng Bạo** báo "không thấy tab BOSS Cuồng Bạo": trang *Sự Kiện* mở lại đúng tab dùng lần trước và dải tab
  dưới cùng cuộn ngang, nên tab boss có thể nằm ngoài màn. Giờ kéo dải tab sang trái tới hết rồi sang phải tới hết để
  tìm (thử trên game 24/10: đang ở *Thí Luyện Sinh Tồn*, tìm được tab boss sau ~4 giây).
- **BOSS Cuồng Bạo** không công được ("popup đang mở không phải boss", 24/10): popup boss đóng gần như ngay khi boss
  đang bị cả server đánh; bot thấy nút *Công* ở một ảnh rồi đọc tiêu đề ở ảnh chụp sau 80 ms thì popup đã mất. Giờ
  kiểm nút *Công* và tiêu đề *BOSS* trên cùng một ảnh rồi bấm *Công* ngay. Popup boss có lúc tự đóng trong < 0,5 giây,
  có lúc đứng yên nhưng cú bấm bị nuốt: chưa ra bảng xuất quân thì popup còn -> bấm lại, popup mất -> chờ thêm 3 giây
  (bảng xuất quân có thể đang mở chậm) rồi bấm boss mở lại popup; tối đa 4 lần.
- Trang *Sự Kiện* đang đứng sẵn ở tab BOSS mà bot vẫn kéo hết dải tab (mất 15 giây): giờ nhìn thêm 2,5 giây cho trang
  hiện hẳn rồi mới kéo.
- **Chữa trị**: thêm mẫu icon lính chữa xong thứ 3 (mũ len trắng, kính bảo hộ, tai nghe) — trước chỉ nhận ra 2 kiểu nên
  lính loại này chữa xong không được bấm nhận về.
- **Kim cương** bấm nhầm mỏ đang có người đào (log đầy "không mở được popup mỏ"): icon kim cương trên bản đồ chiến
  lược luôn màu trắng, bot lại xét màu icon. Giờ xét **màu số cấp** trong ô tối dưới icon — trắng = trống (bấm), xanh
  lá = xe mình, xanh dương = người cùng liên minh, đỏ = đồng minh / địch (lướt qua, không bấm). Log ghi mỗi màn có bao
  nhiêu mỏ mỗi loại.
- **Kim cương** thấy mỏ trống nhưng bấm không vào (game vẫn ở bản đồ chiến lược): bản đồ còn **trôi theo quán tính**
  sau khi kéo nên bot bấm vào chỗ icon đã trôi đi. Giờ chờ bản đồ đứng yên rồi mới tìm, chụp lại xác nhận icon còn
  đúng chỗ trước khi bấm, bấm không ăn thì tìm lại và bấm thêm một lần; vẫn không vào thì bỏ qua mỏ đó (không bấm mò
  giữa màn nữa — trước đây hay trúng nhà người chơi).
- **Kim cương** vẫn đi tìm khi đã hết xe: số xe rảnh giờ lấy số nhỏ hơn giữa "xe không có đồng hồ" và ô *đang đi/tổng*
  (ô *3/3* = hết xe dù đồng hồ dưới một xe chưa hiện), và mỗi lần zoom vào mỏ kiểm tra lại cột xe — hết xe thì dừng
  tìm, về căn cứ.
- **Kim cương** đã zoom tới mỏ mà vẫn báo "không mở được popup": camera không phải lúc nào cũng đặt mỏ vào giữa màn
  (23/10 mỏ nằm sát mép trái), mẫu cũ lại dính số cấp "4". Thêm mẫu chỉ có cụm tinh thể, tìm trên cả màn và bấm mỏ
  gần tâm nhất; không thấy mỏ thì không bấm mò.
- **Kim cương** thấy mỏ trống mà bấm không mở được (nguyên nhân thật, thử trên game 23/10): trên bản đồ chiến lược,
  bấm vào **hình** viên kim cương chỉ làm nó sáng lên; phải bấm vào **ô số cấp** ngay dưới thì popup mỏ mới mở — và
  mở **ngay tại chỗ**, không zoom vào. Bot giờ bấm ô số (chưa mở thì bấm lại một lần), tìm nút *Thu thập* quanh chỗ
  vừa bấm và đọc tiêu đề / toạ độ / *Người thu thập* theo vị trí popup thật (sát mép thì đọc trên cả màn); đóng popup
  bằng ESC. Hết xe ở bước chọn xe thì dừng cả lượt tìm. Chạy thử `diamond --dry-run` trên game: mở popup, đọc đúng
  *KC Lv1 (20, 97) cách 52 km, trống*.
- Màu số kim cương: xanh dương và đỏ bị đảo nhau trong log (ảnh MaaFramework là BGR) — đã sửa; nhận "trống" không
  bị ảnh hưởng.

## [2.16.3] — 2026-10-23

### Đổi
- Giao diện rõ hơn: mỗi tính năng có **dòng tiêu đề đậm kèm công tắc bật/tắt cùng dòng** (vd *Săn Kho Báu ●*, *Zombie
  Khổng Lồ ●*) thay cho dòng "Bật" riêng; đang bật thì tên sáng + vạch màu của tab, tắt thì tên xám. Bấm vào tên cũng
  bật/tắt. Tiêu đề nhóm và chữ gợi ý sáng hơn cho dễ đọc.

## [2.16.2] — 2026-10-23

### Sửa
- Nhắn chat Liên Minh không gửi được ở liên minh có **5 tab** chat (báo không nhận ra kênh Liên Minh — liên minh 4 tab
  thì được): bot bấm tab theo toạ độ cố định của bố cục 4 tab. Giờ tìm tab *Liên Minh* và tab con *Trò chuyện* theo
  **chữ** trên thanh tab (đúng với mọi số tab), xác nhận đang chọn đúng rồi mới gõ (thêm mẫu tab *Liên Minh* đang chọn
  cho chat 5 tab — tab hẹp nên chữ nhỏ hơn). Kho Báu mùa giải mở chat cũng dùng cách này.
- Kẹt ở màn chat có khung **Thông báo Liên Minh** (~73 s sau Start, 23/10): lúc rảnh mà màn chat / popup che bản đồ thì
  bấm **X** của thông báo rồi *Quay lại* ngay, không chờ lượt *làm mới góc nhìn*. Popup khác có nút X cũng được đóng.
- Lì xì: bấm icon lì xì đầu khung chat mà danh sách chưa mở thì bấm lại một lần (lần đầu ngay sau khi mở chat hay bị bỏ qua).

## [2.16.1] — 2026-10-23

### Thêm
- Lì xì Liên Minh: **báo Telegram / Zalo khi phát hiện lì xì chưa nhận** (số lượng + ảnh danh sách), gửi ngay trước khi
  bot bấm nhận để có thể nhận tay trên điện thoại. Tắt được bằng công tắc *Báo Telegram / Zalo* trong mục Lì xì.

### Sửa
- Chữa trị: icon đang chữa (3 dấu **+ xanh** và số % đỏ) thì không mở Bệnh Viện nữa — trước đây cứ 2 phút mở rồi đóng
  Bệnh Viện suốt thời gian chữa (~3 s mỗi lần, có thể chen vào lúc có kho báu). Icon băng gạc trơn (còn lính bị thương)
  thì vẫn mở Bệnh Viện bấm *Chữa Trị* như cũ.
- Nhận lính chữa xong: thêm mẫu icon lính nữ (mũ có kính); icon này có 3 kiểu theo loại lính, kiểu thứ 3 chưa có mẫu.

## [2.16.0] — 2026-10-22

### Thêm
- **Mở game từ AutoLastZ**: nút *Mở game* cạnh danh sách cửa sổ — mở qua launcher `Last Z.exe` (như bấm shortcut;
  game cần tham số launcher truyền), chờ cửa sổ hiện, chỉnh 720×950, chờ vào tới bản đồ.
- **Tự mở game khi Start** (tab Cài đặt → Game, mặc định bật): bấm Start mà chưa có cửa sổ Last Z thì mở game, vào bản
  đồ xong tự chạy. *Đường dẫn game* để trống = tự tìm (`%LOCALAPPDATA%\Last Z\Last Z.exe`, hoặc suy từ game đang chạy
  và tự nhớ nếu cài chỗ khác).
- Danh sách cửa sổ **tự quét mỗi 5 giây** (bỏ nút ⟳), kèm trạng thái: *đang chạy*, *thu nhỏ*, *sai cỡ*.
- Mở game xong tự **đóng các popup mở đầu** (sự kiện / thông báo, nút X hoặc quay lại) tới khi đứng ở bản đồ Thế Giới.
- **Game tắt giữa chừng thì tự mở lại** (khi bật *Tự mở game khi Start*): phát hiện cửa sổ game mất ngay (trước đây
  bấm mù nút Thế Giới 2 phút rồi dừng hẳn — 22/10 23:21), mở lại qua launcher, vào bản đồ rồi chạy tiếp; tối đa 3 lần
  mỗi giờ, báo Telegram / Zalo mỗi lần.

## [2.15.1] — 2026-10-22

### Sửa
- Bạo Quân Zombie gọn và nhanh hơn: bấm đầu lâu → *Tổ Đội* → *Hành Quân*, xe về thì lặp lại. Chưa thấy *Tổ Đội* thì bấm
  đầu lâu thêm lần nữa thay vì bấm ra ngoài bản đồ — cú bấm đó trúng ô đất, mở menu Sở Trường / Xây dựng / Dời Thành
  che boss làm các lượt sau càng hỏng (22/10 21:03–21:07). Thất bại chỉ nghỉ 10 s (trước 30 s).
- Đang có sự kiện Bạo Quân Zombie thì không *làm mới góc nhìn* (không chuyển Trụ Sở ↔ Thế Giới mỗi ~75 s).

## [2.15.0] — 2026-10-22

### Thêm
- Kho Báu: **biết có cướp được hòm hay không.** Sau khi spam, bot mở chat Liên Minh, bấm thẻ *"… đã được khám phá
  xong!"* mới nhất (bỏ qua thẻ *"thưởng gấp đôi"*) và xem danh sách Chi Tiết: dòng của mình nền xanh (ở vị trí nào cũng
  được) = cướp được. Thẻ bị tin mới đẩy lên thì cuộn chat lên tìm (tối đa 3 lần). Cướp được thì gửi tin *Nhắn chat liên minh* (nếu có nhập) vào chat Liên Minh trong game; kết quả
  ghi vào log và ảnh `khobau_won` / `khobau_lost`, không gửi Telegram / Zalo.
- Tab **Mùa Giải**: thêm **Zombie** (đánh một mình, nút *Công*, ~9 thể lực Lv1) và **Zombie Khổng Lồ** (*Tổ Đội*,
  ~19 thể lực Lv6), mỗi loại có Bật / Cấp / Số lần đánh như khủng long, đánh xen kẽ với khủng long. Thể lực không đủ cho
  một loại thì chỉ dừng loại đó; không đủ cho loại rẻ nhất thì dừng cả tab.

### Đổi
- Ảnh debug (`debug/*.png` khi một bước thất bại, ảnh sau mỗi lần spam) chỉ lưu khi license có tính năng
  **`development`** (cấp cho người test trên portal NexKey); bản cho khách không ghi ảnh màn hình game nữa. Log chữ vẫn
  ghi như cũ. Chạy từ mã nguồn thì luôn lưu.
- Tab *Khủng long* đổi tên thành **Mùa Giải**; tiêu đề mục bỏ chú thích "(ô trái)" / "(ô phải)". Cấu hình và mã license
  giữ nguyên (`dino`).

### Sửa
- **Kho báu xen ngang việc phụ:** đang đào / kim cương / radar / mùa giải / lì xì… mà thấy ghim máy bay thì bỏ dở ngay
  (kiểm tra mỗi 2 s trong lúc làm), dọn màn về bản đồ rồi đi kho báu — trước đây phải chờ việc phụ xong (kim cương ~1
  phút), ghim bị tin chat mới che mất là lỡ kho báu.
- Mùa Giải thiếu thể lực: **nghỉ 10 phút rồi thử lại** (chỉ nghỉ loại đắt nếu còn đủ cho loại rẻ hơn), không dừng hẳn
  tới lần Start sau nữa.
- Vừa Start, các việc phụ không còn dồn liền nhau: lần đầu chạy cách nhau 15 s theo thứ tự ưu tiên.
- Bấm Stop: chỉ báo "Đã dừng" (và cho Start lại) khi vòng bot đã thoát hẳn — trước đây bot còn bấm thêm 2–3 s sau đó,
  Start ngay có thể chạy chồng hai vòng.
- Kho báu của **liên minh khác**: bấm trực thăng thì game báo *"Một kho báu thuộc Liên Minh khác đang được khám phá"*
  (không có Kính lúp / đồng hồ) nhưng bot vẫn báo Telegram rồi thử đào + mở đồng hồ mỗi phút (22/10 15:46). Giờ nhận ra
  popup này, đóng lại (ESC), không báo, và chỉ bỏ qua đúng trực thăng đó (cùng chỗ trên màn) trong 1 phút rồi kiểm tra lại; trực thăng ở
  chỗ khác và kho báu chia sẻ trong chat vẫn được bấm ngay.
- Kho Báu bị bỏ lỡ khi đang đánh Zombie Khổng Lồ (22/10 15:28): bấm thẻ trực thăng trong chat xong, camera còn đang bay
  tới nơi, 3 s sau chưa thấy trực thăng nên bot đi làm việc phụ. Giờ chờ trực thăng hiện tối đa 8 s; chưa thấy thì giữ
  ưu tiên kho báu 90 s — không làm việc phụ nào (Mùa Giải, đào, radar…), cứ 20 s mở chat bấm lại thẻ trực thăng mới nhất.
- Nguyên nhân gốc của báo nhầm *"kho báu kế tiếp"*: hình trực thăng trên thẻ *"đã được khám phá xong"* trong chat khớp
  mẫu trực thăng bản đồ (0.90), nên bot tưởng kho báu đã xong vẫn còn sống và bấm vào thẻ. Giờ trực thăng chỉ được tính
  khi không đứng trong màn chat.
- Nhắn chat có thể vào nhầm kênh: mẫu tab *Liên Minh* / *Trò chuyện* là giao diện tiếng Anh cũ ("Alliance" / "Chat")
  nên không bao giờ khớp, bot gõ vào tab đang mở sẵn (có thể là *Thế Giới*). Giờ bấm tab theo vị trí rồi kiểm tra đúng
  *Liên Minh → Trò chuyện* đang được chọn mới gõ; không chắc thì không gửi (lưu ảnh `chat_tab`).
- *Gửi thử* báo "đã gửi" nhưng không có gì được gửi: chữ chưa vào ô nhập (ô vẫn "Nhấn để nhập văn bản"). Giờ bot chỉ
  bấm thanh chat khi chat chưa mở, bấm ô nhập rồi gõ, kiểm tra nút gửi (máy bay giấy) đã hiện mới bấm gửi, và chỉ ghi
  "đã gửi" khi nút đó biến mất; thử lại một lần nếu chưa gõ được.
- Tiếng Việt có dấu bị thành "?" ("Chúc mừng ạ" → "Chúc m?ng ?"): gõ bằng ký tự Unicode thay vì mã ANSI.

## [2.14.0] — 2026-10-21

### Thêm
- **Lì xì Liên Minh** (tab *Sự kiện*, mã license `event`): thấy ghim bao lì xì đỏ ở góc dưới-phải bản đồ → mở chat →
  bấm icon lì xì đầu khung chat (có số chưa nhận) → *Lịch sử Lì Xì* → *Nhận* từng thẻ → *Nhận* trên bao lì xì → *Xác nhận*
  (KC cộng thẳng vào tài khoản) → *Quay lại*. Danh sách tự đóng sau mỗi lần nhận nên bot mở lại icon cho cái kế tiếp.
  Ghim bị tin chat mới hơn che mất nên ngoài ghim còn mở chat kiểm tra định kỳ (*Mở chat kiểm tra mỗi*, mặc định 900 s,
  0 = chỉ khi thấy ghim).

## [2.13.2] — 2026-10-21

### Sửa
- Kho Báu: sau khi giành hòm, bot mở chat bấm thẻ trực thăng mới nhất để xem có kho báu kế tiếp — nhưng trực thăng của
  kho báu vừa xong còn hiện trên bản đồ vài phút nên bị coi là kho báu mới và báo nhầm *"Phát hiện máy bay (kho báu kế
  tiếp)"* (21/10 16:38), rồi Phase A lại bấm trực thăng cũ nhiều lần. Giờ sau spam, thông báo "phát hiện máy bay" chỉ gửi
  khi Phase C đọc được đồng hồ (kho báu mới thật), và trong `after_spam_ignore_sec` (120 s) Phase A bỏ qua trực thăng /
  thẻ chat cũ.

## [2.13.1] — 2026-10-21

### Sửa
- Kim cương: nhận ra bản đồ chiến lược cả khi bảng chú giải góc trái bị ẩn (thêm mẫu nút *Mô tả* dưới minimap) —
  21/10 15:19–15:33 bot zoom được nhưng tưởng thất bại, mỗi phút mất 15 s rồi bỏ.
- Kim cương: toạ độ căn cứ đọc sai (OCR trả X=42 Y=50) làm mọi mỏ bị coi là quá xa — giờ kiểm tra hợp lý khi đọc và
  tự phát hiện sai khi khoảng cách theo toạ độ lệch > 80 km so với ước tính pixel, đọc lại lượt sau.
- Kẹt ở màn lạ (vd radar còn mở sau Stop/Start): sau khi bấm ra ngoài thử *Quay lại* / *Đóng* ngay, không đợi lượt sau
  (trước mất ~3 phút mới thoát).

## [2.13.0] — 2026-10-21

### Thêm
- Kho Báu → mục *Khi cướp được*: ô **Nhắn chat liên minh** (nội dung nhập sẵn) + nút **Gửi thử** (mở chat → Liên Minh →
  gõ → Enter → quay lại; lưu ảnh `chat_typed` / `chat_sent` trong `debug/` để đối chiếu). Điều kiện "cướp được" chưa
  có cách nhận biết nên tin chỉ gửi khi bước này được bổ sung (đang chờ dấu hiệu từ người dùng).

## [2.12.4] — 2026-10-21

### Sửa
- Kim cương: bấm nhầm icon trắng không phải mỏ (vd nhà người chơi) rồi **lăn chuột thêm làm game văng ra bản đồ lãnh
  thổ** (21/10 09:02 và 09:07). Giờ: bỏ icon sát mép màn (bị HUD che), không bấm lại icon đã thử trong lượt, bấm xong mà
  vẫn ở bản đồ chiến lược thì **không lăn chuột**, không zoom được thì về căn cứ thay vì bỏ game ở zoom xa; đóng bảng 🔍
  chắc chắn trước khi lăn; lưu ảnh `diamond_popup` / `diamond_zoom` / `diamond_lost` để chỉnh mẫu nhận diện.

## [2.12.3] — 2026-10-21

### Sửa
- Bot kẹt 15 phút ở popup *Hành Quân* sau khi gửi xe đào Kim cương (21/10 06:37): cú bấm *Hành Quân* không ăn nhưng bot
  vẫn báo "đã gửi đội" và không ai đóng popup (nó không có nút X), HUD bị che nên không việc nào chạy. Giờ Đào và Kim
  cương **chờ popup đóng** mới tính là đã gửi; không đóng thì bấm ra ngoài, bỏ qua lượt, lưu ảnh `gather_march` /
  `diamond_march`. Vòng lặp chính thấy popup xuất quân còn mở thì bấm ra ngoài; làm mới góc nhìn mà vẫn không thấy
  Trụ Sở / Thế Giới thì bấm ra ngoài và lưu ảnh `stuck_view_*.png` (tối đa 10 phút/lần).
- Đào chỉ chạy khi thấy nút 🔍 (bản đồ thế giới thường) — trước gate bằng nút Trụ Sở, nút này có cả ở bản đồ chiến lược
  nên bot đọc nhầm số xe ở đó ("không đọc được số xe — thử 1 lượt").

## [2.12.2] — 2026-10-21

### Sửa
- Kho Báu: ảnh mẫu nút *Kính lúp* có dính dòng chữ "Thám Dò" bên dưới nên điểm bấm lệch xuống dưới nút — đã cắt bỏ, bấm
  đúng tâm nút.

## [2.12.1] — 2026-10-21

### Sửa
- Kho Báu: sau khi đội đi đào, bấm đúng tâm trực thăng chỉ mở popup đội (marker đội đè lên) nên không ra đồng hồ —
  giờ thử thêm 3 điểm khác trên thân máy bay, đóng popup lạ giữa các lần; không được thì lưu ảnh `khobau_noclock_*.png`.
- Kho Báu (Đào + giành hòm): game không còn hỏi *Xác nhận* sau *Hành Quân* — không log nhầm "bỏ qua bước đào" nữa.
- Mở chat (kho báu kế tiếp, kiểm tra hòm): bấm đúng thanh chat (y≈915) — trước bấm hụt phía trên nên "không mở được chat".

## [2.12.0] — 2026-10-20

### Đổi
- Tính năng ngoài gói license **vẫn hiện nhưng khoá**: mọi công tắc, ô nhập, chip, nút chọn chế độ trong mục đó chuyển
  xám và không bấm được (trước chỉ mờ tên tab, bên trong vẫn chỉnh được dù không chạy). Khoá theo đúng mã tính năng:
  thiếu `diamond` thì chỉ khoá mục Kim cương, thiếu `season` chỉ khoá Kho Báu mùa giải…
- Dòng *Sẽ chạy* và chấm tab chỉ tính việc gói cho phép, trùng với những gì Start thực sự chạy.
- Đổi license lúc đang mở app (nhập key, *Kiểm tra lại*, đổi gói trên portal) → khoá/mở lại ngay.

## [2.11.0] — 2026-10-20

### Thêm (giao diện, gói 3)
- Dòng **Sẽ chạy: …** ngay dưới hàng tab và **chấm màu trên tên tab** có việc đang bật — nhìn ra bot sẽ làm gì khi Start
  mà không phải bấm qua từng tab; đổi ngay khi gạt công tắc, chưa cần lưu.
- Bộ đếm đủ các việc trên dải thông tin: Giành hòm · Đào · Tổ đội (khủng long, zombie) · Boss · Radar.
- Có bản mới: **băng vàng** nguyên bề ngang dưới dải thông tin với nút *Cập nhật* (thay dòng chữ nhỏ dễ tràn).

### Đổi
- *Cửa sổ game* gọn thành một hàng (tên mục, công tắc từng cửa sổ, nút ⟳) — trả chỗ cho nội dung tab.
- Tab *Sự kiện* có màu cam riêng (trước trùng vàng với Kho Báu).

## [2.10.7] — 2026-10-20

### Đổi (giao diện, gói 2 — dễ đọc)
- Chữ gợi ý dưới các ô sáng hơn (đạt tương phản 4,5:1), không còn mờ như trước.
- Tiêu đề mục không IN HOA nữa (chữ hoa có dấu cỡ nhỏ khó đọc), cỡ 9pt, bỏ phần mô tả vị trí icon trong ngoặc
  (*Bệnh viện*, *Nhiệm vụ Radar*, *Kim cương*, *BOSS Cuồng Bạo*, *Telegram*, *Zalo*).
- Gợi ý ở Khủng long, Sự kiện, Radar, Kim cương, Thông báo rút còn một dòng.

## [2.10.6] — 2026-10-20

### Sửa
- 2.10.5 sập ngay khi mở (`bad screen distance "0 10"` — tham số `pady` sai kiểu ở dải thông tin header). Ai đã lỡ cập nhật
  2.10.5 thì tải bộ cài 2.10.6 từ trang Releases và cài đè.

## [2.10.5] — 2026-10-20

### Đổi (giao diện, gói 1b)
- Header xếp lại: hàng trên chỉ còn logo, tên, trạng thái và Start/Stop; **license · lượt giành hòm · lượt đào · dòng cập
  nhật** nằm trên một dải riêng nguyên bề ngang — hết cảnh bộ đếm bị cắt khi trạng thái dài ra lúc đang chạy.
- Tab Kho Báu dùng từ dễ hiểu: chế độ *Đào + giành hòm / Chỉ giành hòm / Chỉ thông báo* (thay *Đào Full / Bỏ Đào / Chỉ
  MayBay*), *Bắt đầu bấm khi còn*, *Bấm thêm sau khi hết giờ*, *Nhịp bấm (ms) min–max* trên một hàng, *Độ lệch điểm bấm*;
  gợi ý rút còn một dòng. Nút *Thử bấm 3 giây*. Mã cửa sổ (0x…) chỉ hiện khi có nhiều cửa sổ game.

## [2.10.4] — 2026-10-20

### Sửa (giao diện, gói 1)
- Bộ đếm trên đầu không còn bị cắt chữ (*spam Kho Báu* · *lượt đào*).
- Ô số không hiện `.0` thừa (15.0 → 15); config cũng lưu số nguyên khi là số nguyên.
- Mọi ô nhập cùng bề rộng, mép phải thẳng hàng.
- Chip chọn tài nguyên (tab Đào): đang chọn = nền màu + ✓, tắt = viền mảnh không nền — nhìn ra ngay cái nào bật.
- Khung Hoạt động không còn dòng tiếng Anh `license state VALID` của thư viện license.

## [2.10.3] — 2026-10-20

### Đổi
- License: tab *Sự kiện* (Bạo Quân Zombie, BOSS Cuồng Bạo) dùng mã tính năng riêng **`event`** trên NexKey, không còn
  đi chung gói *Khủng long*. Gói chưa có `event` thì tab bị khoá và hai việc này bị bỏ qua khi Start (các việc khác vẫn chạy).

## [2.10.2] — 2026-10-20

### Đổi
- Cập nhật: app mở lâu ngày tự kiểm tra bản mới mỗi 24 giờ (`update.check_every_hours`), có bản mới thì hiện dòng vàng
  và ghi log một lần để người dùng bấm cập nhật — không tự cài. Log lúc tải không in link nữa.

## [2.10.1] — 2026-10-20

### Đổi
- Tab mới **Sự kiện** chứa *Bạo Quân Zombie* và *BOSS Cuồng Bạo* (trước nằm trong tab *Khủng long*). Cấu hình chuyển từ
  `dino.zombie` / `dino.boss` sang `events.zombie` / `events.boss`; `config.json` cũ được tự chuyển, không mất cài đặt.
  Hai việc này vẫn thuộc gói license *Khủng long*.

## [2.10.0] — 2026-10-20

### Thêm
- **Kiểm tra cập nhật**: lúc mở app (và nút *Kiểm tra cập nhật* trong Công cụ) bot đọc `versions.json` trên GitHub
  (`0xphuong/autolastz-releases`). Có bản mới thì dòng vàng *⬆ Có bản x.y.z — bấm để cập nhật* hiện cạnh trạng thái; bấm
  vào là tải bộ cài (kiểm tra SHA-256 + kích thước), chạy cài im lặng — app tự đóng, cài xong tự mở lại, `config.json`
  giữ nguyên. Không cập nhật khi bot đang chạy. Tắt kiểm tra tự động bằng `update.enabled: false` trong `config.json`.
- Dòng lệnh: `python -m autolastz update [--download]`.

### Đổi
- Bộ cài: cài im lặng (`/SILENT`) xong cũng mở lại app (trước đây chỉ mở khi cài bằng tay).

## [2.9.4] — 2026-10-20

### Thêm
- Kho Báu **nối tiếp**: nhiều kho báu được chia sẻ sát nhau (hôm 20/10 có các cặp cách nhau 2–5 phút) thì spam xong kho
  báu #1, bot mở chat ngay, bấm thẻ trực thăng mới nhất; còn trực thăng trên bản đồ = kho báu #2 còn sống → báo Telegram /
  Zalo → canh → spam, rồi #3, #4… cho tới khi thẻ mới nhất là kho báu đã xong (lúc đó mới dọn dẹp / kiểm hòm như cũ,
  tốn thêm ~10 giây). Trong lúc canh #1 không bỏ sang #2.

### Sửa
- Thông báo "phát hiện máy bay" được gửi lại cho từng kho báu (trước đây cooldown 10 phút nên kho báu thứ hai không được báo).
- Vào Phase C mà 12 giây không thấy đồng hồ (kho báu đã xong / chưa tới nơi) thì về Phase A ngay thay vì thử mở lại 3 lần
  (~25 giây).

## [2.9.3] — 2026-10-19

### Đổi
- Spam giành hòm, theo dữ liệu đo trên game thật (đồng hồ Kho Báu **không chạy đều** — mỗi đồng minh đào là nó rút bớt
  20–90 giây một cú, vd `02:16 → 01:43 → 01:20` trong 3 giây):
  - Vòng đọc đồng hồ nhanh gấp ~3 (các kiểm tra phụ — mất kết nối, popup mùa giải, kim cương — chỉ chạy 5 vòng một lần),
    nên sau mỗi cú nhảy bot tin số mới sau ~1 giây thay vì ~3 giây.
  - Spam tới **quá mốc 0** một khoảng (*Spam thêm sau mốc 0*, mặc định 10 giây) thay vì thời lượng cố định *Spam trong*
    (trước đây mặc định hết đúng lúc đồng hồ về 0, chỉ còn vài giây bấm sau khi hòm hiện).
  - Đồng hồ biến mất khi còn ≤ 60 giây (popup tự đóng vì đã tới lúc) → spam ngay, không chờ ~20 giây mở lại popup.
- Spam giành hòm: điểm bấm **trôi như bấm tay** thay vì một điểm cố định — mỗi cú lệch một bước nhỏ so với cú trước,
  thỉnh thoảng nhích xa hơn, luôn nằm trong hình tròn bán kính *Bán kính trôi điểm bấm* (ô cũ *Lệch ngẫu nhiên*,
  trước là nhiễu vuông độc lập từng cú) quanh tâm kho báu. Mặc định 20 px; config cũ đang để 0 thì vẫn bấm một điểm —
  chỉnh ở tab Kho Báu.

## [2.9.2] — 2026-10-19

### Sửa
- BOSS Cuồng Bạo — rà soát an toàn sau khi chạy thật:
  - Chỉ bấm *Công* khi tiêu đề popup đúng là *BOSS Cuồng Bạo*. Trước đây bot bấm mù vào giữa màn sau *Đến*; nếu camera
    lệch thì popup căn cứ người chơi / khủng long hoang cũng có nút *Công* và bot có thể đánh nhầm.
  - Kiểm tra khung vàng đã sang đúng xe sau khi bấm chân dung (bấm lại 1 lần); không được thì bỏ lượt thay vì để game gửi
    xe chọn sẵn (xe 1) dù cấu hình chỉ cho phép xe khác.
  - Thêm *Giữ lại thể lực tối thiểu* (mặc định 100): xe công boss về gần như ngay nên bot công lại mỗi 2 phút, trước đây
    chỉ dừng khi dưới 10 thể lực — cạn sạch thể lực của khủng long / zombie. Chạm mức thì nghỉ 10 phút.
  - Sau lượt công, bấm Trụ Sở → Thế Giới đưa camera về căn cứ (boss cách ~230 km, các việc khác chạy ở đó là sai chỗ).
  - Bấm *Đến* trượt thì đóng trang Sự Kiện trước khi quay về (trước đây để trang mở, vòng chính có thể kẹt).
  - Hẹn mở lại trang tối đa 2 giờ (OCR giờ Tận Thế đọc sai không làm lỡ cả mốc 6 giờ).
  - Ô *Xe được dùng* chỉ nhận 1–10; chọn xe không tồn tại thì báo trong log thay vì im lặng.

## [2.9.1] — 2026-10-19

### Sửa
- BOSS Cuồng Bạo: cú bấm vào boss ngay sau *Đến* đôi khi bị game nuốt (camera tới boss nhưng popup không mở, log
  "không thấy nút Công"). Giờ chờ trang sự kiện đóng hẳn rồi mới bấm, và thử bấm boss lại tối đa 4 lần.
- BOSS Cuồng Bạo và Bạo Quân Zombie không còn gửi phím ESC khi một bước thất bại: ESC lúc không có popup làm game hiện
  hộp thoại "Thoát trò chơi". Giờ đóng popup bằng cách bấm ra ngoài như các tính năng khác.

## [2.9.0] — 2026-10-19

### Thêm
- **BOSS Cuồng Bạo** (tab *Khủng long* → mục *BOSS Cuồng Bạo*, mặc định tắt): sự kiện xuất hiện lúc 0h / 6h / 12h /
  18h giờ Tận Thế. Khi có xe rảnh trong số xe được chọn, bot mở *Sự Kiện* (góc trên phải) → tab *BOSS Cuồng Bạo* →
  *Đến* → bấm boss → *Công* → chọn xe → *Hành Quân* (10 thể lực/lần), mỗi xe rảnh được chọn công một lần mỗi lượt. Ô
  *Xe được dùng* (vd `1,3`) để chọn xe, để trống = mọi xe. Chưa có boss (trang không có nút *Đến*) thì đọc *Giờ Tận
  Thế hiện tại* trên trang để mở lại đúng mốc kế tiếp, không mở trang liên tục. Thuộc gói license *Khủng long*.

## [2.8.0] — 2026-10-19

### Thêm
- **Bạo Quân Zombie** (tab *Khủng long* → mục *Bạo Quân Zombie (sự kiện)*, mặc định tắt): khi icon đầu lâu có đồng hồ
  đếm ngược hiện ở cột trái bản đồ thế giới, bot bấm icon (game đưa camera tới boss) → *Tổ Đội* → *Hành Quân*, lặp mỗi
  vòng khi còn xe rảnh cho tới hết sự kiện. Không giới hạn số lần; thất bại thì nghỉ 30 giây rồi thử lại. Thuộc gói
  license *Khủng long* (không thêm mã tính năng mới).

## [2.7.1] — 2026-10-16

### Đổi
- **Giao diện mới**: khung *Hoạt động* (log) nằm ngang ở dưới (~1/4 chiều cao, kéo thanh chia để đổi tỉ lệ); phần cấu
  hình chiếm cả bề ngang phía trên, nội dung tab cuộn được. Cửa sổ hẹp lại (~660 px) để đặt cạnh cửa sổ game.
- Tab không có trong gói license không còn thêm 🔒 vào tên (làm hàng tab tràn, che tab Chữa trị / Radar / Cài đặt):
  chữ tab mờ đi và đầu trang có băng thông báo kèm nút *Nhập / xem license*.

### Sửa
- Radar chỉ làm được **một** nhiệm vụ mỗi loại: nhiều ghim cùng tiêu đề (vd 3 ô *Giúp Đỡ Đồng Minh*, 2 mỏ *Tranh
  Đoạt*) bị coi là đã làm sau ô đầu, bot cứ bấm ghim mà không bấm *Đến* tới khi xong lượt. Giờ đánh dấu theo vị trí
  ghim; thiếu xe / thể lực thì chỉ bỏ loại nhiệm vụ đó. Tối đa 10 nhiệm vụ mỗi lượt mở radar.

## [2.7.0] — 2026-10-16

### Thêm
- **License (NexKey)**: tab *Cài đặt → License* để nhập license key, xem gói, hạn và số cửa sổ được dùng; nút
  *Kiểm tra lại* và *Gỡ khỏi máy này* (trả lại lượt kích hoạt). Góc trên cạnh trạng thái có nhãn license, bấm vào để
  mở tab.
- Gói license quyết định việc được chạy: **Basic** (Kho Báu + thông báo, 1 cửa sổ), **Pro** (thêm Đào, Kim cương,
  Chữa trị, 3 cửa sổ), **Ultimate** (tất cả, 10 cửa sổ). Tab không có trong gói bị đánh dấu khoá. Bấm Start với việc gói không
  có thì việc đó được bỏ qua (ghi log), cấu hình vẫn giữ nguyên.
- Dòng lệnh: `python -m autolastz license [status|activate KEY|refresh|deactivate]`; `run` và `diamond` kiểm tra
  license như nút Start.

### Đổi
- Chưa có license (hoặc license hết hạn / bị tạm ngưng): không chạy bot; các công cụ *Kiểm tra nhận diện*, *Chụp màn
  hình*, *Test spam* vẫn dùng được.
- Mất mạng: bot vẫn chạy theo lần kiểm tra license gần nhất tối đa 10 ngày (3 ngày + 7 ngày gia hạn). Đang chạy mà
  license bị khoá thì bot tự dừng.
- Thêm thư viện `protobuf`, `cryptography` (requirements.txt); SDK NexKey nằm ở `nexkey/` (Apache-2.0).

## [2.6.2] — 2026-10-16

### Sửa
- Kho Báu mùa giải bỏ lỡ lượt cướp khi cú bấm *Công* bị game nuốt ("không mở được popup Hành Quân" dù popup kho báu
  vẫn mở): bấm lại *Công* một lần.
- Thông báo "Kho Báu còn …" sai (vd 01:59:59 khi thật ra còn ~1 phút): hai lần đọc sát nhau một đồng hồ khác đang
  đứng yên vẫn được chốt. Giờ chỉ báo khi đã thấy đồng hồ thật sự đếm lùi.

## [2.6.1] — 2026-10-15

### Thêm
- **Nhận lính chữa xong**: chữa trị xong, icon lính (mũ sắt) hiện cạnh 🔍 — bấm để nhận lính về (lực chiến tăng lại),
  rồi kiểm tra Bệnh Viện ngay để chữa đợt tiếp.

### Sửa
- Popup **Kho Báu mùa giải** bị nhận nhầm là popup Kho Báu trực thăng (cùng có đồng hồ + nút sao / chia sẻ): bot vào
  Phase C, gửi thông báo "Kho Báu còn …" sai và spam vào kho báu mùa giải. Giờ popup có dòng "Lượt Cướp Bóc" được bỏ
  qua và đóng.
- Đóng popup Kho Báu mùa giải bằng phím **ESC** — trước đây bấm lại vào kho báu không đóng mà để popup mở.

## [2.6.0] — 2026-10-15

### Thêm
- **Kho Báu mùa giải** (tab *Kho Báu*): định kỳ tìm thẻ chia sẻ kho báu trong chat liên minh, tới kho báu, **báo
  Telegram / Zalo theo tên** (Lương Thực / Điện / Gỗ / Xu Z) kèm thời gian còn lại và số lượt đã cướp, rồi đi cướp
  (Công → Hành Quân, −8 thể lực) nếu còn lượt trong ngày và còn xe rảnh. Có thể chỉ thông báo, không đi cướp.

## [2.5.1] — 2026-10-15

### Đổi
- Thông báo Kho Báu tách làm **hai tin**: *Phát hiện máy bay Kho Báu* gửi ngay khi bấm trực thăng (trên bản đồ hoặc
  chia sẻ trong chat) để tới vị trí kho báu — mỗi sự kiện một lần; *Kho Báu còn HH:MM:SS* gửi như trước khi đọc được
  đồng hồ.

## [2.5.0] — 2026-10-15

### Thêm
- Thông báo **phát hiện Kho Báu qua Zalo** (Zalo Bot Platform, gửi chữ) bên cạnh Telegram (gửi ảnh): điền bot token +
  chat id ở tab *Cài đặt*; kênh nào có thông tin thì gửi, có cả hai thì gửi cả hai.
- Nút **Gửi thử thông báo** trong tab *Cài đặt*.

### Sửa
- Hàng tab bị tràn (mất tab *Cài đặt*) sau khi thêm tab *Radar*: nới cột cài đặt.
- Săn khủng long không dừng khi hết thể lực mà báo "không mở được popup Tổ Đội" lặp lại mỗi phút: thiếu thể lực thì
  nút *Hành Quân* thành *Bổ sung Nhiên Liệu* (không bao giờ bấm). Giờ đọc thể lực ngay khi popup mở, dưới 16 thì dừng.

## [2.4.0] — 2026-10-15

### Thêm
- **Nhiệm vụ Radar** (tab *Radar*): định kỳ mở radar (icon chảo vệ tinh trên 🔍), bấm **Nhận nhanh**, rồi làm các
  nhiệm vụ còn trống — tranh đoạt tài nguyên (Công → Hành Quân), diệt căn cứ địch (Công, −5 thể lực), đánh khủng long
  (Tổ Đội, −16), giúp đỡ đồng minh (Hỗ trợ, −10). Bật / tắt từng loại; thiếu xe rảnh hoặc thể lực thì bỏ qua.

## [2.3.0] — 2026-10-15

### Thêm
- **Tự nhận thưởng chiến đấu** khủng long (tab *Khủng long*, mặc định bật): khi icon vé *Thưởng Chiến Đấu* hiện bên
  phải nút 🔍, bấm icon → **Nhận nhanh** (nhận tất cả), kể cả sau khi đã đánh đủ số lần.

## [2.2.2] — 2026-10-15

### Sửa
- Săn khủng long hay báo "không mở được bảng 🔍" / "không mở được popup Tổ Đội" khi mạng hoặc game chậm: chờ popup tới
  8 giây, thử mở bảng 🔍 lại một lần, và chờ popup Tổ Đội đóng tới 6 giây sau *Hành Quân* (trước đây popup đóng chậm
  bị tính là thất bại, lượt đó không được đếm nên bot có thể đánh lố).
- Mỗi bước săn khủng long thất bại đều lưu ảnh màn hình vào `debug\dino_*.png` (tự xoá sau 24 giờ) để xem nguyên nhân.

## [2.2.1] — 2026-10-15

### Thêm
- Săn được cả **Khủng Long Nhanh** (ô trái) lẫn **Khủng Long Kiếm** (ô phải): mỗi loại bật / cấp / số lần riêng, bật
  cả hai thì đánh xen kẽ. Cấu hình 2.2.0 tự chuyển sang Khủng Long Kiếm.

### Sửa
- Bấm nhầm Khủng Long Nhanh khi cài Khủng Long Kiếm (báo "không chỉnh được cấp Lv45"): ảnh mẫu cũ chứa dòng "Khủng
  Long" giống nhau ở cả hai ô. Giờ nhận ra theo dòng chữ *Nhanh* / *Kiếm* và kiểm tra lại tiêu đề popup sau khi Tìm.
- Chỉnh cấp không bỏ cuộc khi đọc chữ `LvN` hụt lúc thanh trượt đang chạy hiệu ứng.

## [2.2.0] — 2026-10-15

### Thêm
- **Săn Khủng Long Kiếm** (tab *Khủng long*): qua 🔍 chọn Khủng Long Kiếm, đặt cấp (1–60), Tìm → *Tổ Đội* →
  *Hành Quân* bằng xe rảnh bất kỳ. Đủ **số lần đánh** (mặc định 15) thì ngừng; hết thể lực (16/lần) thì dừng. Bộ đếm
  lưu ở `dino_state.json`, đặt lại mỗi lần Start.

## [2.1.3] — 2026-10-15

### Sửa
- Không tự chữa trị khi game thêm icon khác (vd vé sự kiện) cạnh nút 🔍 làm icon chữ thập bị đẩy sang phải: mở rộng
  vùng tìm ra cả dải icon bên trái, thêm ảnh mẫu icon không lấp lánh.

## [2.1.2] — 2026-10-15

### Sửa
- **Bot "mù" sau vài phút chạy** (bỏ lỡ Kho Báu): cách chụp FramePool trả mãi một khung hình cũ khi Windows ngừng vẽ
  màn hình (RDP thu nhỏ / ngắt) — bot tưởng vẫn ở bản đồ thế giới, mỗi lần làm mới góc nhìn chỉ bấm Trụ Sở rồi kẹt ở
  căn cứ. Đổi mặc định sang **PrintWindow**.
- Tự phát hiện ảnh chụp đóng băng (không đổi 2 phút) và **tự kết nối lại** cửa sổ game; phiên dừng bất thường vì lỗi
  khác cũng tự chạy lại sau 10 giây.

## [2.1.1] — 2026-10-15

### Đổi
- Log và ảnh trong `debug\` chỉ giữ **24 giờ**: `autolastz.log` xoay vòng mỗi giờ (24 bản); bản sao `maafw.bak.*`
  và ảnh `khobau_*` / `shot_*` cũ hơn 24 giờ tự xoá (khi mở app và mỗi giờ).
- Bỏ nút *Mở thư mục log* trên giao diện.

## [2.1.0] — 2026-10-15

### Thêm
- **Tự động chữa trị thương binh** (tab *Chữa trị*): định kỳ xem icon chữ thập cạnh 🔍; Bệnh Viện rảnh thì bấm
  *Chữa Trị*, đang chữa thì bỏ qua. Không bao giờ bấm *Hoàn thành ngay* (💎) hay *Tăng Tốc*.
- **Tự xin trợ giúp liên minh** cho lượt chữa (icon có bắt tay → "Đã yêu cầu hỗ trợ từ tất cả Đồng Minh").

### Sửa
- Bộ cài tự tắt `AutoLastZ.exe` trước khi cài đè / gỡ — trước đây cài đè lúc app đang mở thất bại (mã 5).
- Dòng ghi chú trong giao diện tự xuống dòng thay vì bị cắt.

### Đổi
- Tab *Đào tài nguyên* rút gọn thành *Đào* để vừa 4 tab.

## 2.0.0 — 2026-10-14

Viết lại toàn bộ Zomobots / AutoLastZ 1.x (mất mã nguồn) trên [MaaFramework](https://github.com/MaaXYZ/MaaFramework)
cho Last Z bản PC. Không còn inject DLL vào game: chụp nền + click bằng Win32 message (`SendMessageWithCursorPos`).

### Thêm
- **Săn Kho Báu** (trực thăng): Phase A tìm trực thăng (bản đồ / chat liên minh), Phase B đào (Kính lúp → Hành Quân →
  Xác nhận), Phase C OCR đồng hồ đếm ngược và spam-click giành hòm. Chế độ *Đào Full*, *Bỏ Đào*, *Chỉ MayBay*.
- **Đào tài nguyên** qua nút 🔍: Gỗ, Lương thực, Điện, Xu Z — cấp từ cao xuống thấp, chỉ đào mỏ trống, xoay vòng loại.
- **Đào Kim cương**: zoom ra bản đồ chiến lược, quét xoắn ốc quanh căn cứ tìm mỏ trắng (trống), lọc theo cấp tối thiểu
  và bán kính km (tính từ toạ độ popup).
- **Số xe đi đào**: chỉ dùng N xe dưới cùng, xe trên cùng để dự phòng cho Kho Báu / việc khác.
- **Telegram**: gửi ảnh khi phát hiện Kho Báu (kèm thời gian còn lại).
- Giao diện tkinter tối kiểu Windows 11: thanh trạng thái, bộ đếm, tab cấu hình, log màu theo loại việc.
- Logo, bộ cài Inno Setup (cài cho user, không cần Admin), script build `build/build.ps1`.
- Lệnh dòng lệnh: `list`, `screenshot`, `check`, `tap`, `click`, `swipe`, `scroll`, `test-spam`, `diamond --dry-run`, `run`.

### Bỏ (so với 1.x)
- Hook DLL `LastZHook.dll`, license, auto-update, Sandboxie, xem / điều khiển từ xa.

[2.7.1]: https://github.com/0xphuong/autolastz/compare/v2.6.2...v2.7.1
[2.6.2]: https://github.com/0xphuong/autolastz/compare/v2.6.1...v2.6.2
[2.6.1]: https://github.com/0xphuong/autolastz/compare/v2.6.0...v2.6.1
[2.6.0]: https://github.com/0xphuong/autolastz/compare/v2.5.1...v2.6.0
[2.5.1]: https://github.com/0xphuong/autolastz/compare/v2.5.0...v2.5.1
[2.5.0]: https://github.com/0xphuong/autolastz/compare/v2.4.0...v2.5.0
[2.4.0]: https://github.com/0xphuong/autolastz/compare/v2.3.0...v2.4.0
[2.3.0]: https://github.com/0xphuong/autolastz/compare/v2.2.2...v2.3.0
[2.2.2]: https://github.com/0xphuong/autolastz/compare/v2.2.1...v2.2.2
[2.2.1]: https://github.com/0xphuong/autolastz/compare/v2.2.0...v2.2.1
[2.2.0]: https://github.com/0xphuong/autolastz/compare/v2.1.3...v2.2.0
[2.1.3]: https://github.com/0xphuong/autolastz/compare/v2.1.2...v2.1.3
[2.1.2]: https://github.com/0xphuong/autolastz/compare/v2.1.1...v2.1.2
[2.1.1]: https://github.com/0xphuong/autolastz/compare/v2.1.0...v2.1.1
[2.1.0]: https://github.com/0xphuong/autolastz/releases/tag/v2.1.0
