-- TÍN HUD | BLOX FRUITS | PURPLE ROYAL EDITION
-- UI translation layer. The external loader runs separately and can change.
-- Use TARGET_GUI_NAME only if you know the exact name of the hub's ScreenGui.
-- Start network I/O while the local interface is being built.
local fetched,source
task.spawn(function()
    fetched,source=pcall(function() return game:HttpGet("https://raw.githubusercontent.com/SylPhinn/SylPhinHub/refs/heads/main/BloxFruits") end)
end)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local env = getgenv and getgenv() or _G
-- Release a previous UI from this translation series when switching in the same session.
local previous={
    KitsuneMonoLanguage="KitsuneMonoLanguageCleanup",
    GbZyuuRubyLanguage="GbZyuuRubyLanguageCleanup",
    ZenPrismLanguage="ZenPrismLanguageCleanup",
    VoidSilverLanguage="VoidSilverLanguageCleanup",
    TeddyVioletLanguage="TeddyVioletLanguageCleanup",
    AjjansCrimsonLanguage="AjjansCrimsonLanguageCleanup",
    AchaoticLanguageSwitch="AchaoticLanguageCleanup",
    OrcaSilverLanguage="OrcaSilverLanguageCleanup",
    TenzMonoLanguage="TenzMonoLanguageCleanup"
}
for name,cleanup in pairs(previous) do
    if type(env[cleanup])=="function" then pcall(env[cleanup]) end
end
local CLEANUP = "TinHudLanguageCleanup"
if type(env[CLEANUP]) == "function" then pcall(env[CLEANUP]) end
-- Optional: set this to the exact ScreenGui name if auto-detection misses it.
local TARGET_GUI_NAME = ""
local roots = {playerGui}
local function addRoot(root)
    if typeof(root) ~= "Instance" then return end
    for _, old in ipairs(roots) do if old == root then return end end
    table.insert(roots, root)
end
pcall(function() addRoot(game:GetService("CoreGui")) end)
if type(gethui) == "function" then pcall(function() addRoot(gethui()) end) end
local dict = {
['Info And Status']='Thông tin và trạng thái', ['Farming']='Cày cuốc', ['Setting']='Cài đặt', ['Fishing']='Câu cá', ['Quest And Item']='Nhiệm vụ và vật phẩm', ['Sea Event']='Sự kiện biển', ['Volcano Event']='Sự kiện núi lửa', ['Mirage And Race']='Đảo bí ẩn và tộc', ['Stats And Esp']='Chỉ số và ESP', ['Fruit And Raid']='Trái ác quỷ và Raid', ['Local Player']='Nhân vật', ['Teleport']='Dịch chuyển', ['Shopping']='Cửa hàng', ['Miscellaneous']='Khác', ['Dojo']='Võ đường', ['Droco Trial']='Thử thách Draco', ['Volcano Crafting']='Chế tạo núi lửa', ['Prehistoric Island']='Đảo tiền sử', ['Mirage Island']='Đảo bí ẩn', ['FullMoon Status']='Trạng thái trăng tròn', ['Races V2 And V3']='Tộc V2 và V3', ['Trial Race V4']='Thử thách tộc V4', ['Stats']='Chỉ số', ['Stats Value']='Số điểm cộng', ['Fruit']='Trái ác quỷ', ['Stock Fruit']='Trái đang bán', ['Advance Fruit Stock']='Kho trái nâng cao', ['Normal Fruit Stock']='Kho trái thường', ['Error while retrieving data.']='Lỗi khi lấy dữ liệu.', ['Raid']='Đột kích', ['Dungeon']='Hầm ngục', ['Combat']='Chiến đấu', ['Quest Player']='Nhiệm vụ người chơi', ['Local Player Setting']='Cài đặt nhân vật', ['Sea']='Biển', ['Island']='Đảo', ['Portal']='Cổng', ['Shop']='Cửa hàng', ['Fighting Style']='Võ thuật', ['Accessories']='Phụ kiện', ['Weapon']='Vũ khí', ['Fragment']='Mảnh vỡ', ['Server']='Máy chủ', ['GUI']='Giao diện', ['Boost FPS']='Tăng FPS', ['Other']='Khác', ['ChangeBusoStage']='Đổi cấp Haki vũ trang', ['Turn on Time']='Bật thời gian đã chọn', ['Turn on increase Boats']='Bật tăng tốc thuyền', ['Turn on Low CPU']='Giảm tải CPU', ['Turn on Fast Mode']='Bật chế độ nhanh', ['Turn on RTX Mode']='Bật chế độ RTX', ['Turn on Full Bright']='Bật sáng tối đa', ['Remove Sky Fog']='Xóa sương mù', ['Rain Fruits (Client)']='Mưa trái ác quỷ (hiển thị cục bộ)', ['Set Pirate Team']='Chọn phe hải tặc', ['Set Marine Team']='Chọn phe hải quân', ['Unlock All Portals']='Mở tất cả cổng', ['Select Haki States']='Chọn cấp Haki', ['Turn on Walk on Water']='Bật đi trên nước', ['Turn on Ice Walk']='Bật đi trên băng', ['Disable Leader Board GUI']='Ẩn bảng xếp hạng', ['Redeem All Codes']='Nhập tất cả code', ['Rejoin Server']='Vào lại máy chủ', ['Hop Server']='Đổi máy chủ', ['Hop to Lowest Players']='Đổi sang máy chủ ít người nhất', ['Hop to Lowest Pings Server']='Đổi sang máy chủ ping thấp nhất', ['Input Job Id']='Nhập Job ID', ['Copy Job ID']='Sao chép Job ID', ['Open Awakenings Expert']='Mở chuyên gia thức tỉnh', ['Open Title Selection']='Mở chọn danh hiệu', ['Dash No Cooldown']='Lướt không hồi chiêu', ['Enable Fly']='Bật bay', ['Speed Fly Mode']='Tốc độ bay', ['Ignore Same Teams']='Bỏ qua cùng phe', ['Accept Allies']='Chấp nhận đồng minh', ['Get Fruit In Inventory Below 1M']='Lấy trái dưới 1 triệu trong kho', ['Kill Aura']='Tự diệt quái xung quanh', ['Change Transparency can see']='Điều chỉnh độ trong suốt để dễ nhìn', ['Swap Drago Race']='Đổi tộc Draco', ['Look Moon + Auto V3']='Nhìn trăng và tự bật V3', ['Talk With Stone']='Nói chuyện với phiến đá', ['All Players On Server']='Tất cả người chơi trong máy chủ', ['Aimbot Status']='Trạng thái tự ngắm', ['Aimbot Method Skills']='Tự ngắm kỹ năng', ['Aimbot Camera Closet Players']='Tự ngắm người gần camera', ['Instance Energy [ INF ]']='Năng lượng vô hạn', ['Instance Soru [ INF ]']='Soru vô hạn', ['Instance Mink V3 [ INF ]']='Mink V3 vô hạn', ['Instance Observation Range [ INF ]']='Tầm quan sát vô hạn',
}
local phrases = {
{'Prehistoric Island','Đảo tiền sử'}, {'Mirage Island','Đảo bí ẩn'}, {'Dragon Eggs','trứng rồng'}, {'Dino Bones','xương khủng long'}, {'Volcanic Magnet','nam châm núi lửa'}, {'Volcano Event','sự kiện núi lửa'}, {'Dragon Dojo','võ đường rồng'}, {'Advanced Fruit Dealer','đại lý trái nâng cao'}, {'Highest Point','điểm cao nhất'}, {'Mirage Chest','rương đảo bí ẩn'}, {'Race Doors','cửa tộc'}, {'Temple of Time','đền thời gian'}, {'Ancient Clock','đồng hồ cổ'}, {'Ancient One','người cổ đại'}, {'Legendary Sword','kiếm huyền thoại'}, {'Haki Color','màu Haki'}, {'Sea Event Island','đảo sự kiện biển'}, {'Advanced Dealer','đại lý nâng cao'}, {'Player Quest','nhiệm vụ người chơi'}, {'Select Players','người chơi đã chọn'}, {'Blox Fruit','trái ác quỷ'}, {'Refund Stats','đặt lại chỉ số'}, {'Reroll Race','đổi tộc ngẫu nhiên'}, {'Safe Mode','chế độ an toàn'}, {'Next Island','đảo tiếp theo'}, {'Raid Chip','chip Raid'}, {'Microchip Law','chip Law'}, {'Tween To','di chuyển đến'}, {'Tween to','di chuyển đến'}, {'Teleport To','dịch chuyển đến'}, {'Teleport to','dịch chuyển đến'}, {'Auto','Tự động'}, {'Select','Chọn'}, {'Upgrade','nâng cấp'}, {'Collect','thu thập'}, {'Find','tìm'}, {'Start','bắt đầu'}, {'Complete','hoàn thành'}, {'Train','luyện'}, {'Craft','chế tạo'}, {'Buy','mua'}, {'Kill','tiêu diệt'}, {'Store','cất'}, {'Drop','thả'}, {'Random','quay ngẫu nhiên'}, {'Travel','đến'}, {'Teleport','dịch chuyển'}, {'Tween','di chuyển'}, {'Status','trạng thái'}, {'Esp','ESP'}, {'Player','người chơi'}, {'Chest','rương'}, {'Fruit','trái ác quỷ'}, {'Flower','hoa'}, {'Berry','quả mọng'}, {'Island','đảo'}, {'Melee','võ thuật'}, {'Swords','kiếm'}, {'Sword','kiếm'}, {'Gun','súng'}, {'Defense','phòng thủ'}, {'Gear','bánh răng'}, {'Pull Lever','kéo cần gạt'}, {'Look At Moon','nhìn trăng'}, {'Awakening','thức tỉnh'}, {'Enable','bật'}, {'Get','lấy'}, {'Reset','đặt lại'}, {'False','Không'}, {'True','Có'}, {'Moon','Trăng'}, {'Next Night','Đêm tiếp theo'}, {'Sea','Biển'}, {'Exit','lối thoát'}, {'Spectate','quan sát'}, {'Aim Method','cách ngắm'}, {'Time','thời gian'}, {'Open','mở'}, {'Farm','cày'}, {'Boss','boss'}, {'Mastery','thông thạo'}, {'Level','cấp độ'}, {'Attack','tấn công'}, {'Skill','kỹ năng'}, {'Skills','kỹ năng'}, {'Fast','nhanh'}, {'Speed','tốc độ'}, {'Boat','thuyền'}, {'Fishing','câu cá'}, {'Quest','nhiệm vụ'}, {'Material','nguyên liệu'}, {'Chest','rương'}, {'Hop','đổi máy chủ'}, {'Health','máu'}, {'Distance','khoảng cách'}, {'Weapon','vũ khí'}, {'Refresh','làm mới'}, {'Stop','dừng'}, {'Enable','bật'}, {'Disable','tắt'}, {'Patch','vá'}, {'After','sau'}, {'When','khi'}, {'All','tất cả'}, {'Method','phương thức'}, {'Human','người'}, {'Angel','thiên thần'}, {'FishMan','người cá'}, {'Black Leg','Hắc Cước'}, {'ElectricClaw','Vuốt Điện'}, {'DragonTalon','Long Trảo'}, {'Fishman Karate','Karate Người Cá'}, {'Buso','Haki vũ trang'}, {'Ken','Haki quan sát'}, {'Geppo','nhảy trên không'}, {'Soru','lướt nhanh'},
}

-- Common UI labels and alternative spellings.
local extra = {
    ["Main"]="Chính", ["General"]="Chung", ["Settings"]="Cài đặt",
    ["Information"]="Thông tin", ["Info"]="Thông tin", ["Home"]="Trang chủ",
    ["Farm"]="Cày cuốc", ["Auto Farm"]="Tự động cày", ["Auto Farm Level"]="Tự động cày cấp",
    ["Auto Farm Nearest"]="Tự động cày quái gần nhất", ["Select Weapon"]="Chọn vũ khí",
    ["Select Mob"]="Chọn quái", ["Select Boss"]="Chọn boss", ["Select Material"]="Chọn nguyên liệu",
    ["Select Island"]="Chọn đảo", ["Auto Farm Chest"]="Tự động cày rương",
    ["Auto Farm Boss"]="Tự động cày boss", ["Auto Farm Material"]="Tự động cày nguyên liệu",
    ["Fast Attack"]="Đánh nhanh", ["Bring Mobs"]="Gom quái", ["Accept Quests"]="Nhận nhiệm vụ",
    ["UI Scale"]="Kích thước giao diện", ["Normal"]="Bình thường", ["Small"]="Nhỏ", ["Large"]="Lớn",
    ["Sea Events"]="Sự kiện biển", ["Race"]="Tộc", ["Races"]="Các tộc", ["Quests"]="Nhiệm vụ",
    ["Items"]="Vật phẩm", ["Materials"]="Nguyên liệu", ["Players"]="Người chơi",
    ["Fruits"]="Trái ác quỷ", ["Misc"]="Khác", ["Miscellaneous"]="Khác", ["Visuals"]="Hiển thị",
    ["Enabled"]="Đã bật", ["Disabled"]="Đã tắt", ["On"]="Bật", ["Off"]="Tắt",
    ["Search"]="Tìm kiếm", ["Search..."]="Tìm kiếm...", ["Close"]="Đóng", ["Cancel"]="Hủy",
    ["Confirm"]="Xác nhận", ["Save"]="Lưu", ["Loading..."]="Đang tải...", ["Refresh"]="Làm mới",
    ["Select"]="Chọn", ["None"]="Không có", ["Not Found"]="Không tìm thấy", ["Found"]="Đã tìm thấy",
    ["Status"]="Trạng thái", ["Full Moon"]="Trăng tròn", ["Kitsune Island"]="Đảo Kitsune",
    ["Frozen Dimension"]="Không gian băng giá", ["Auto Fishing"]="Tự động câu cá",
    ["Auto Sell Fish"]="Tự động bán cá", ["Select Fishing Rod"]="Chọn cần câu",
    ["Select Bait"]="Chọn mồi câu", ["Auto Buy Bait"]="Tự động mua mồi",
    ["Auto Random Fruit"]="Tự động quay trái", ["Auto Store Fruit"]="Tự động cất trái",
    ["Auto Collect Fruit"]="Tự động nhặt trái", ["Auto Start Raid"]="Tự động bắt đầu Raid",
    ["Auto Awakening"]="Tự động thức tỉnh", ["Auto Train V4"]="Tự động luyện V4",
    ["Auto Pull Lever"]="Tự động kéo cần gạt", ["Auto Complete Trial Race"]="Tự động hoàn thành thử thách tộc",
    ["Server Hop"]="Đổi máy chủ", ["Rejoin"]="Vào lại", ["Copy"]="Sao chép", ["Discord"]="Discord",
    ["Language"]="Ngôn ngữ", ["Theme"]="Giao diện", ["Notifications"]="Thông báo"
}
for k,v in pairs(extra) do dict[k]=v end
local legacyStatusLabels={
    ["Status And Server"]="Trạng thái và máy chủ",
    ["Live world status and server diagnostics"]="Trạng thái thế giới và thông tin máy chủ",
    ["Farm Setup"]="Cài đặt cày cuốc", ["Skill Setup"]="Cài đặt kỹ năng",
    ["MOON PHASE"]="Giai đoạn mặt trăng", ["NEXT NIGHT"]="Đêm tiếp theo",
    ["WORLD"]="Thế giới", ["ELITE HUNTER"]="Thợ săn tinh anh",
    ["TYRANT EYES"]="Mắt Tyrant", ["BOSSES NEARBY"]="Boss gần đây",
    ["NONE VISIBLE"]="Không thấy", ["NOT VISIBLE"]="Không thấy",
    ["NOT FOUND"]="Không tìm thấy", ["WORLD TIMER"]="Thời gian thế giới",
    ["SERVER TIMER"]="Thời gian máy chủ", ["NEXT CHALICE / FIST"]="Chén thánh / Nắm đấm tiếp theo",
    ["Online"]="Trực tuyến", ["Offline"]="Ngoại tuyến", ["Idle"]="Chờ",
    ["BLOX FRUIT · V2"]="BLOX FRUIT · V2"
}
for k,v in pairs(legacyStatusLabels) do dict[k]=v end
local legacyFarmLabels={
 ["Level, Targets & Materials"]="Cấp độ, mục tiêu và nguyên liệu",
 ["Quest, Bring & Positioning"]="Nhiệm vụ, gom quái và vị trí",
 ["Active: Idle"]="Hoạt động: Đang chờ",
 ["Level & Mastery Farm"]="Cày cấp và thông thạo",
 ["Farm Method"]="Phương thức cày", ["Quest Farm..."]="Cày nhiệm vụ...",
 ["Double Quest"]="Nhiệm vụ kép", ["Nearest Distance"]="Khoảng cách gần nhất",
 ["Auto Mastery Farm"]="Tự động cày thông thạo", ["Mastery Health %"]="Ngưỡng máu để cày thông thạo %",
 ["Quest & Enemy Bring"]="Nhiệm vụ và gom quái",
 ["Quest Accept..."]="Nhận nhiệm vụ...", ["Walk to NPC"]="Đi tới NPC",
 ["Auto Set Spawn Point"]="Tự động đặt điểm hồi sinh", ["Bring Enemies"]="Gom quái",
 ["Bring Radius"]="Bán kính gom quái", ["Movement & Positioning"]="Di chuyển và vị trí",
 ["Tween Speed"]="Tốc độ di chuyển", ["Teleport Method"]="Phương thức dịch chuyển",
 ["Use Portal Teleport"]="Dùng cổng dịch chuyển", ["World"]="Thế giới",
 ["Bosses"]="Boss", ["Dragon"]="Rồng", ["Quest"]="Nhiệm vụ", ["Quest Farm"]="Cày nhiệm vụ",
 ["Level, Targets and Materials"]="Cấp độ, mục tiêu và nguyên liệu"
}
for k,v in pairs(legacyFarmLabels) do dict[k]=v end
-- Exact captions have priority over individual words.
local extraFarmLabels={
    ["Blox Fruits"]="Blox Fruits", ["Idle"]="Đang chờ",
    ["Home"]="Trang chủ", ["Farming"]="Cày cuốc", ["Shop"]="Cửa hàng",
    ["Travel"]="Di chuyển", ["Fruit & Raid"]="Trái & Raid", ["Sea Event"]="Sự kiện biển",
    ["Automated level, material, boss & chest farming"]="Tự cày cấp, kiếm nguyên liệu, săn boss và nhặt rương",
    ["Automated level, material, boss and chest farming"]="Tự cày cấp, kiếm nguyên liệu, săn boss và nhặt rương",
    ["Main Farming"]="Cày cuốc chính", ["Auto Farm Level"]="Tự động cày cấp",
    ["Quest progression & nearest mob"]="Theo nhiệm vụ và quái gần nhất",
    ["Auto Farm Cake Prince"]="Tự săn Cake Prince",
    ["Cake Land mobs & Mirror Dimension"]="Quái ở Đảo Bánh và Thế Giới Gương",
    ["Auto Farm Bone"]="Tự farm xương", ["Auto Farm Bones"]="Tự farm xương",
    ["Haunted Castle nearest mob rotation"]="Luân phiên đánh quái gần nhất ở Lâu Đài Ma",
    ["Auto Farm Tyrant of the Skies"]="Tự săn Tyrant of the Skies",
    ["Tiki Outpost mobs & Eagle Boss"]="Quái ở Tiền Đồn Tiki và boss Đại Bàng",
    ["Auto Farm Materials"]="Tự kiếm nguyên liệu", ["Auto Farm Chests"]="Tự nhặt rương",
    ["Auto Farm Bosses"]="Tự săn boss", ["Auto Farm Nearest Mob"]="Tự đánh quái gần nhất",
    ["Boss Farming"]="Săn boss", ["Chest Farming"]="Nhặt rương",
    ["Material Farming"]="Kiếm nguyên liệu", ["Mastery Farming"]="Cày thông thạo",
    ["Fruit & Raids"]="Trái & Raid", ["Nearest Mob"]="Quái gần nhất",
    ["Search..."]="Tìm kiếm...", ["Search…"]="Tìm kiếm…", ["Search features..."]="Tìm chức năng...",
    ["Search features"]="Tìm chức năng", ["No results found"]="Không tìm thấy kết quả",
    ["Configuration"]="Cấu hình", ["Save Config"]="Lưu cấu hình",
    ["Load Config"]="Tải cấu hình", ["Reset Config"]="Đặt lại cấu hình"
}
for k,v in pairs(extraFarmLabels) do dict[k]=v end
-- TENZ HUB. Exact labels take precedence over single-word substitutions.
local tenzLabels={
    ["TENZ HUB"]="TENZ HUB", ["B L O X F R U I T S"]="B L O X F R U I T S",
    ["Items"]="Vật phẩm", ["Melee"]="Cận chiến", ["Fruit"]="Trái ác quỷ",
    ["Boss"]="Boss", ["Race"]="Tộc", ["Sea"]="Biển", ["Prehistoric"]="Đảo tiền sử",
    ["Event"]="Sự kiện", ["Events"]="Sự kiện", ["Fishing"]="Câu cá",
    ["Player & PvP"]="Người chơi & PvP", ["Player &amp; PvP"]="Người chơi &amp; PvP",
    ["Player and PvP"]="Người chơi và PvP", ["Player"]="Người chơi",
    ["Find, buy, raid, awaken"]="Tìm, mua, đột kích và thức tỉnh",
    ["Find, buy, raid & awaken"]="Tìm, mua, đột kích và thức tỉnh",
    ["Find, buy, raid and awaken"]="Tìm, mua, đột kích và thức tỉnh",
    ["Finder"]="Tìm trái", ["Select Fruit"]="Chọn trái", ["Select Fruits"]="Chọn trái",
    ["Auto Find Fruit"]="Tự tìm trái", ["Fruit Spawn Notify"]="Báo khi trái xuất hiện",
    ["Toast when a fruit spawns in the world"]="Hiện thông báo khi có trái mới",
    ["Auto Collect Fruit Spawn"]="Tự nhặt trái mới xuất hiện",
    ["Flies to every fruit that spawns and picks it up"]="Bay đến nhặt từng trái mới xuất hiện",
    ["Bring Fruit"]="Gom trái", ["Picks up every fruit on the map"]="Nhặt tất cả trái trên bản đồ",
    ["Next Fruit Spawn"]="Lần xuất hiện tiếp theo",
    ["Minutes until the next world fruit"]="Số phút còn lại đến khi có trái mới",
    ["Shop"]="Cửa hàng", ["Auto Random Fruit"]="Tự động quay trái",
    ["Rolls the Blox Fruit Gacha whenever the cooldown is ready"]="Quay Gacha ngay khi hết thời gian chờ",
    ["Rolls the Blox Fruit Gacha whenever the cooldown ends"]="Quay Gacha ngay khi hết thời gian chờ",
    ["Rolls the Blox Fruit Gacha whenever the cooldown is up"]="Quay Gacha ngay khi hết thời gian chờ",
    ["Auto Buy Fruit"]="Tự mua trái", ["Auto Store Fruit"]="Tự động cất trái",
    ["Go To Advanced Fruit Dealer"]="Đến đại lý trái cao cấp",
    ["Advanced Fruit Dealer"]="Đại lý trái cao cấp", ["Blox Fruit Dealer"]="Đại lý trái ác quỷ",
    ["Blox Fruit Gacha"]="Gacha trái ác quỷ", ["Snipe Fruits"]="Trái cần canh mua",
    ["Auto Snipe Mirage Dealer"]="Tự canh mua ở đảo Mirage",
    ["Buys picked fruits from the Advanced Fruit Dealer"]="Mua trái đã chọn ở đại lý cao cấp",
    ["Buys picked fruits from the Advanced Fruit Dealer on Mirage Island"]="Mua trái đã chọn ở đại lý trên đảo Mirage",
    ["Eat Priority"]="Ưu tiên ăn", ["Auto Eat Best Fruit"]="Tự ăn trái tốt nhất",
    ["Eats the priciest picked fruit you own"]="Ăn trái đắt nhất bạn có trong danh sách",
    ["Eats the priciest picked fruit you own when available"]="Ăn trái đắt nhất đã chọn khi có sẵn",
    ["Raid"]="Đột kích", ["Raids"]="Đột kích", ["Select Chip"]="Chọn chip",
    ["Buy Chip"]="Mua chip", ["Auto Buy Chip"]="Tự mua chip", ["Raid Chip"]="Chip đột kích",
    ["Select Raid"]="Chọn đợt đột kích", ["Start Raid"]="Bắt đầu đột kích",
    ["Auto Raid"]="Tự đột kích", ["Auto Next Island"]="Tự sang đảo tiếp theo",
    ["Awaken"]="Thức tỉnh", ["Awakening"]="Thức tỉnh", ["Auto Awaken"]="Tự thức tỉnh",
    ["Flame"]="Lửa", ["Ice"]="Băng", ["Sand"]="Cát", ["Dark"]="Bóng tối",
    ["Light"]="Ánh sáng", ["Magma"]="Dung nham", ["Quake"]="Chấn động",
    ["Buddha"]="Phật tổ", ["Phoenix"]="Phượng hoàng", ["Dough"]="Bột",
    ["Stock"]="Đang bán", ["In Stock"]="Còn hàng", ["Out of Stock"]="Hết hàng",
    ["Search menu"]="Tìm trong menu", ["No results"]="Không có kết quả",
    ["Select All"]="Chọn tất cả", ["Clear Selection"]="Bỏ chọn", ["Reset"]="Đặt lại",
    ["None"]="Không có", ["Default"]="Mặc định", ["Apply"]="Áp dụng", ["Ready"]="Sẵn sàng"
}
for k,v in pairs(tenzLabels) do dict[k]=v end
-- Some builds shorten the subtitle string before displaying it.
local clipped={
    ["Flies to every fruit that spawns and picks it"]="Bay đến nhặt từng trái mới xuất hiện",
    ["Rolls the Blox Fruit Gacha whenever the"]="Quay Gacha mỗi khi",
    ["Buys picked fruits from the Advanced Fruit"]="Mua trái đã chọn ở đại lý cao cấp",
    ["Eats the priciest picked fruit you own when"]="Ăn trái đắt nhất đã chọn khi"
}
for k,v in pairs(clipped) do
    dict[k.."..."]=v.."..."
    dict[k.."…"]=v.."…"
end
-- TÍN HUD captions. Keep the same lookups for labels that are shared with earlier menus.
local ajjansLabels={
    ["Lock"]="Khóa", ["Unlock"]="Mở khóa", ["Locked"]="Đã khóa", ["Unlocked"]="Đã mở khóa",
    ["Main"]="Chính", ["Automation"]="Tự động", ["Events"]="Sự kiện",
    ["Combat"]="Chiến đấu", ["Teleport"]="Dịch chuyển", ["Shop"]="Cửa hàng",
    ["Auto Farm"]="Tự động cày", ["Auto Farm Off"]="Tự cày · Tắt", ["Auto Farm On"]="Tự cày · Bật",
    ["Pick a farm below"]="Chọn mục cày bên dưới",
    ["Fights from above the mob"]="Đánh quái từ trên cao",
    ["Fights from below the mob"]="Đánh quái từ bên dưới",
    ["Fights behind the mob"]="Đánh từ sau lưng quái",
    ["Fights in front of the mob"]="Đánh trực diện",
    ["Level"]="Cấp", ["Kills"]="Đã hạ", ["Kill"]="Hạ", ["EXP"]="KN",
    ["No quest"]="Chưa nhận nhiệm vụ", ["This session"]="phiên này",
    ["Select Weapon"]="Chọn vũ khí", ["Best Stats"]="Chỉ số cao nhất",
    ["Sword"]="Kiếm", ["Gun"]="Súng", ["Blox Fruit"]="Trái ác quỷ",
    ["Quest Priority"]="Ưu tiên nhiệm vụ", ["Farm Priority"]="Ưu tiên cày",
    ["Farm Order"]="Thứ tự cày", ["Priority Order"]="Thứ tự ưu tiên",
    ["Nearest Mobs"]="Quái gần nhất", ["Chests"]="Rương", ["Berries"]="Quả mọng",
    ["Reset Order"]="Đặt lại thứ tự", ["Move Up"]="Đưa lên", ["Move Down"]="Đưa xuống",
    ["The highest farm that is on and has something to do runs. Level always has something to do, so farms under it wait."]=
        "Trong các mục đã bật và có việc, mục trên cùng chạy trước. Cày cấp luôn có việc nên các mục bên dưới phải chờ.",
    ["The highest farm that is on and has something to do runs."]=
        "Trong các mục đã bật và có việc, mục trên cùng chạy trước.",
    ["Level always has something to do, so farms under it wait."]=
        "Cày cấp luôn có việc nên các mục bên dưới phải chờ.",
    ["Current Quest"]="Nhiệm vụ hiện tại", ["Active Quest"]="Nhiệm vụ đang làm",
    ["Farm Mode"]="Chế độ cày", ["Farm Position"]="Vị trí cày", ["Farm Distance"]="Khoảng cách cày",
    ["Above"]="Phía trên", ["Below"]="Phía dưới", ["Behind"]="Phía sau", ["In Front"]="Phía trước",
    ["Auto Quest"]="Tự nhận nhiệm vụ", ["Auto Farm Nearest Mobs"]="Tự đánh quái gần nhất",
    ["Bring Mob"]="Gom quái", ["Auto Haki"]="Tự bật Haki", ["Fighting Styles"]="Võ thuật",
    ["Swords"]="Kiếm", ["Guns"]="Súng", ["Islands"]="Đảo", ["Weapons"]="Vũ khí",
    ["Trading"]="Giao dịch", ["Search settings..."]="Tìm cài đặt...", ["Search anything..."]="Tìm kiếm...",
    ["Loading"]="Đang tải", ["Waiting"]="Đang chờ", ["Running"]="Đang chạy", ["Stopped"]="Đã dừng"
}
for k,v in pairs(ajjansLabels) do dict[k]=v end
local weapons={Sword="KIẾM",Melee="CẬN CHIẾN",Gun="SÚNG",["Blox Fruit"]="TRÁI ÁC QUỶ",
    Fruit="TRÁI ÁC QUỶ",["Best Stats"]="CHỈ SỐ CAO NHẤT"}
for _,sep in ipairs({" · "," • "," | "," - "}) do
    dict["No quest"..sep:sub(1,-2)]="Chưa nhận nhiệm vụ"..sep:sub(1,-2)
    dict["Pick a farm below"..sep:sub(1,-2)]="CHỌN MỤC CÀY"..sep:sub(1,-2)
    for weapon,vi in pairs(weapons) do
        dict["Pick a farm below"..sep..weapon]="CHỌN MỤC CÀY"..sep..vi
    end
end
-- Shared legacy captions.
local legacy={
 ["Farming Other"]="Cày cuốc khác", ["Chrismas Event"]="Sự kiện Giáng sinh",
 ["Christmas Event"]="Sự kiện Giáng sinh", ["Auto Christmas"]="Tự động Giáng sinh",
 ["Christmas"]="Giáng sinh", ["Tree Elf"]="Yêu tinh cây", ["No data"]="Chưa có dữ liệu",
 ["Auto Break Gifts & Kill Christmas Mobs"]="Phá quà và diệt quái",
 ["Auto Deliver Gifts via Chimney"]="Giao quà qua ống khói",
 ["Auto Summon & Kill Krampus"]="Triệu hồi và diệt Krampus",
 ["Hop"]="Đổi máy chủ", ["Fruit and Raid, Dungeon"]="Trái, đột kích và hầm ngục",
 ["Fruit & Raid, Dungeon"]="Trái, đột kích và hầm ngục",
 ["Upgrade Race"]="Nâng cấp tộc", ["Get and Upgrade Items"]="Lấy và nâng cấp đồ",
 ["Get & Upgrade Items"]="Lấy và nâng cấp đồ", ["ESP"]="ESP", ["PVP"]="PVP",
 ["Search section or Function"]="Tìm mục hoặc chức năng",
 ["Search section or Functions"]="Tìm mục hoặc chức năng",
 ["Search section or Func"]="Tìm chức năng", ["Search section or Func..."]="Tìm chức năng...",
 ["Auto Hop"]="Tự đổi máy chủ", ["Server List"]="Danh sách máy chủ",
 ["Gifts"]="Quà", ["Chimney"]="Ống khói", ["Time Left"]="Thời gian còn lại"
}
for k,v in pairs(legacy) do
    dict[k]=v
    if k:find("&",1,true) then dict[(k:gsub("&","&amp;"))]=v end
end
local captions={
 ["Hop Boss SylPhin"]="Đổi máy chủ tìm boss",["Status"]="Trạng thái",
 ["Discord, server, shop stock, player"]="Discord, máy chủ, cửa hàng, người chơi",
 ["Secret Quests"]="Nhiệm vụ ẩn",["Sea 1 island secrets & live event tracker"]="Bí mật đảo Biển 1 và theo dõi sự kiện",
 ["Story, NPC and repeatable quests"]="Cốt truyện, NPC và nhiệm vụ lặp lại",
 ["Events and Candy Shop"]="Sự kiện và cửa hàng kẹo",["Boat, sea beasts and ships"]="Thuyền, quái biển và tàu",
 ["Open"]="Mở",["Open →"]="Mở →",["Open ➜"]="Mở ➜",["Blade Art"]="Kiếm thuật",
 ["Kinetic Edition"]="Phiên bản Kinetic",["Blox Fruits · Ready"]="Blox Fruits · Sẵn sàng",

 ["Control center"]="Trung tâm điều khiển",["Search..."]="Tìm kiếm...",["About"]="Giới thiệu",
 ["Hold and Select Skill"]="Giữ và chọn kỹ năng",["Chrismas Event"]="Sự kiện Giáng sinh",
 ["Fruit Chrismas Event"]="Sự kiện quà trái",["Fruit Christmas Event"]="Sự kiện quà trái",
 ["Auto Break Gifts & Kill Christmas..."]="Tự đập quà và diệt quái Noel",
 ["Auto Present Event"]="Tự nhặt quà",["Auto Open Box"]="Tự mở hộp",["Auto Store Box"]="Tự cất hộp",
 ["Auto Festive Gacha"]="Tự quay thưởng lễ hội",["Festive Gacha"]="Quay thưởng lễ hội",
 ["Present Countdown"]="Đếm ngược nhận quà",["Present Event"]="Sự kiện quà",["No data"]="Chưa có dữ liệu",
 ["Select Zone"]="Chọn khu vực",["Zone Infinite"]="Vùng vô hạn",["Select Sea Events"]="Chọn sự kiện biển",
 ["Select Boat"]="Chọn thuyền",["Select Weapons"]="Chọn vũ khí",["Select Friend"]="Chọn bạn",
 ["Auto Sea Event With Friend"]="Tự làm sự kiện biển cùng bạn",["Auto Repair Ur Ship"]="Tự sửa thuyền",
 ["Auto Sea Event"]="Tự làm sự kiện biển",["Auto Find Mirage"]="Tự tìm đảo ảo",
 ["Use Dragonstorm For Sea Event"]="Dùng Dragonstorm cho sự kiện biển",
 ["Use Click M1 Skull Guitar For Sea Event"]="Dùng M1 Skull Guitar trên biển",
 ["Only Farm Boat and Fish and TerrorShark"]="Chỉ đánh thuyền, cá và TerrorShark",
 ["Only Farm Boat and Seabeast"]="Chỉ đánh thuyền và quái biển",
 ["Kitsune Event"]="Sự kiện Kitsune",["Dungeon Lair"]="Hầm ngục Lair",
 ["Select Account"]="Chọn tài khoản",["Account Buy Boat"]="Tài khoản mua thuyền",
 ["Account Helper Sea Dungeon (Multi)"]="Tài khoản hỗ trợ hầm ngục biển",
 ["Auto Dodge Skill Boss"]="Tự né chiêu boss",

 ["Search all..."]="Tìm tất cả...",["🔍 Search all..."]="🔍 Tìm tất cả...",["Search Islands..."]="Tìm đảo...",
 ["Relics"]="Cổ vật",["Crafts"]="Chế tạo",["Upgrade"]="Nâng cấp",["Sea Events"]="Sự kiện biển",
 ["Islands"]="Đảo",["Fish"]="Câu cá",["Lair"]="Hang ổ",["Frozen Dimension"]="Không gian băng",
 ["Leviathan Crew"]="Đội săn Leviathan",["Auto Lair"]="Tự đi hang",["Lair Settings"]="Cài đặt hang",
 ["Finding the keys"]="Đang tìm chìa",["Keys"]="Chìa",["Lives"]="Mạng",["Rooms"]="Phòng",["Rank"]="Hạng",
 ["Lairs to Enter"]="Chọn hang để vào",["Deselect all"]="Bỏ chọn hết",["Select all"]="Chọn hết",
 ["What to Do in the Lair"]="Hoạt động trong hang",["Burning"]="Lửa",["Crystal"]="Pha lê",
 ["Demonic"]="Ác quỷ",["Heart"]="Trái tim",["North Dragon"]="Bắc Long",["Skyward"]="Thiên không",
 ["Venom"]="Độc",["Online"]="Trực tuyến",["Active"]="Đang bật",

 ["Fruit and Raid, Dungeon"]="Trái, đột kích & hầm ngục",
 ["Fruit and Raid and Dungeon Tab"]="Trái, đột kích & hầm ngục",
 ["Fruit and Raid,..."]="Trái & đột kích",["Fruit and Raid,…"]="Trái & đột kích",
 ["Farming Other"]="Cày khác",["Chrismas Event"]="Giáng sinh",["Sea Event"]="Sự kiện biển",
 ["Devil Fruit"]="Trái ác quỷ",["Random Devil Fruit"]="Quay trái ngẫu nhiên",
 ["Auto Store Fruit"]="Tự cất trái",["Blox Fruit Sniper Shop"]="Săn trái trong cửa hàng",
 ["Buy Blox Fruit Sniper Shop"]="Mua trái đã chọn",["Multi Raid"]="Đột kích nhóm",
 ["Select Player Multi Raid"]="Chọn người cùng đột kích",["Refresh Player"]="Làm mới danh sách",
 ["Account Buy Chip"]="Tài khoản mua chip",["Raids"]="Đột kích",["Select Raid"]="Chọn đột kích",
 ["Get Fruit In Inventory Low Beli"]="Lấy trái trong kho khi ít Beli",
 ["Auto Raid"]="Tự đột kích",["Hop Sever Raid"]="Đổi máy chủ đột kích",
 ["Hop Server Raid"]="Đổi máy chủ đột kích",["Auto Awake Fruit"]="Tự thức tỉnh trái",
 ["Join Dungeon"]="Vào hầm ngục",["Select Account Join"]="Chọn tài khoản tham gia",

 ["SylPhin Hub"]="TÍN HUD",["Farming"]="Cày cấp",["Setting Farm"]="Cài đặt cày cấp",
 ["Select Method Farm"]="Chọn cách cày",["Farm Tyrant of the Skies"]="Đánh Tyrant of the Skies",
 ["Distance Farm Aura"]="Phạm vi Farm Aura",["Ignore Attack Katakuri"]="Bỏ qua Katakuri",
 ["Hop Find Katakuri"]="Đổi máy chủ tìm Katakuri",["Start Farm"]="Bắt đầu cày",
 ["Auto Quest [Katakuri/Bone/Tyrant]"]="Tự nhận NV [Katakuri/Xương/Tyrant]",
 ["Farming Material"]="Cày nguyên liệu",["Select Material"]="Chọn nguyên liệu",
 ["Mastery Farm"]="Cày thông thạo",["Select Method Farm Mastery"]="Chọn cách cày thông thạo",
 ["Farm Mastery"]="Cày thông thạo",["Health %"]="Máu %",["None"]="Không",
 ["Hold and Select..."]="Giữ và chọn...",["Stack Farming"]="Gom quái",

 ["Home"]="Trang chủ",["Farm"]="Cày cấp",["Quests"]="Nhiệm vụ",["Events"]="Sự kiện",
 ["Sea, Kitsune, volcano, race and raids"]="Biển, Kitsune, núi lửa, tộc và đột kích",
 ["Search controls"]="Tìm chức năng",["Sea"]="Biển",["Christmas"]="Giáng sinh",
 ["Sea Lairs"]="Hang biển",["Volcano"]="Núi lửa",["Mirage & Race"]="Đảo ảo & Tộc",
 ["Candy Farm"]="Thu thập kẹo",["Candy Farm (chimneys + gift boxes)"]="Nhặt kẹo (ống khói + hộp quà)",
 ["Status: Off"]="Trạng thái: Tắt",["Status: On"]="Trạng thái: Bật",["Your Loot"]="Vật phẩm nhận được",
 ["Step By Step"]="Từng bước",["Chimney Deliveries"]="Giao quà qua ống khói",
 ["Krampus & Presents"]="Krampus & Quà",["Auto Krampus"]="Tự đánh Krampus",
 ["Claim Free Presents"]="Nhận quà miễn phí",["Present"]="Quà",
 ["Open It And Store The Fruit"]="Mở và cất trái",["Reset If Fruit Storage Is Full"]="Đặt lại khi kho trái đầy",
 ["Pick Up Candy Spills"]="Nhặt kẹo rơi",["Candy Shop"]="Cửa hàng kẹo",["Item"]="Vật phẩm",
 ["2x EXP (15 mins.)"]="x2 KN (15 phút)",["Candy"]="Kẹo",["Stockings"]="Tất",["Ornaments"]="Đồ trang trí",
 ["Deliveries"]="Lượt giao",["Free Fruit Drop"]="Trái miễn phí"
}
for k,v in pairs(captions) do
    dict[k]=v
    dict[(k:gsub("&","&amp;"))]=v
end
-- Match longer phrases first.
table.sort(phrases,function(a,b) return #a[1]>#b[1] end)
-- Reuse Lua patterns for changing counters and status strings.
for _,pair in ipairs(phrases) do
    local pat=pair[1]:gsub("([^%w])","%%%1")
    pair[3]="%f[%w]"..pat.."%f[%W]"
end
local lowerDict={}
for k,v in pairs(dict) do lowerDict[string.lower(k)]=v end
local cache,cacheCount={},0
local function translatePlain(s)
    if s=="" then return s end
    if cache[s] then return cache[s] end
    local out=dict[s] or lowerDict[string.lower(s)]
    if not out then
        local prefix,counter=s:match("^([^:]+)(:%s*%d.*)$")
        local translated=prefix and lowerDict[prefix:lower()]
        if translated then out=translated..counter end
    end
    if not out and (s:sub(-1)=="." or s:sub(-3)=="…") then
        local stem,suffix=s:match("^(.-)%s*(%.+)$")
        if not stem then stem,suffix=s:match("^(.-)%s*(…)$") end
        local match=stem and lowerDict[stem:lower()]
        if match then out=match..suffix end
    end
    if not out then
        out=s:match("^Full Moon in (.+) · read%-only world status$")
        if out then out="Trăng tròn sau "..out.." · trạng thái thế giới" end
    end
    if not out then
        out=s
        for _,p in ipairs(phrases) do
            if out:find(p[1],1,true) then out=out:gsub(p[3],p[2]) end
        end
    end
    -- Replace the provider's visible brand in UI text without changing its loader URL
    -- or the internal signatures used to detect the target interface.
    out=out:gsub("[Ss]yl[Pp]hin%s+[Hh]ub","TÍN HUD")
    out=out:gsub("[Ss]yl[Pp]hin","TÍN")
    if cacheCount>=1200 then table.clear(cache); cacheCount=0 end
    cache[s]=out; cacheCount=cacheCount+1
    return out
end
-- Frequently updated TÍN HUD counters bypass the phrase loop and the string cache.
local fields={level="Cấp",kills="Đã hạ",exp="KN",beli="Beli"}
local function liveCaption(s,lower)
    local n=lower:match("^(%d+) active$")
    if n then return n.." đang bật" end
    local idx=lower:match("^farm%s*·%s*(#%d+)$")
    if idx then return "Cày cấp · "..idx end
    local crew=lower:match("^owner%s*|%s*waiting crew%s*(%(%d+/%d+%))$")
    if crew then return "Chủ thuyền | Chờ đội "..crew end
    if lower:match("^sails until an island with a lair appears, beats your clone at the dark mirror") then
        return (s:gsub("^[^,]+,[^,]+","Đi thuyền tìm đảo có hang, hạ bản sao tại Gương Tối",1))
    end
    if lower:match("^%d+m %d+s$") or lower:match("^%d+s$") then return s end
    local n,time=lower:match("^deliveries:%s*(%d+) left, new ones in (.+)$")
    if n then return "Còn "..n.." lượt giao, thêm sau "..time end
    local delay=lower:match("^free fruit drop:%s*in (.+)$")
    if delay then return "Trái miễn phí sau "..delay end
    if lower:match("^krampus: stockings") then
        return (lower:gsub("krampus","Krampus"):gsub("stockings","Tất"):gsub("ornaments","Đồ trang trí"))
    end
    if lower:match("^this session:") then
        return (lower:gsub("this session","Phiên này"):gsub("boxes","hộp"):gsub("box","hộp"):gsub("deliveries","lượt giao"):gsub("delivery","lượt giao"):gsub("krampus wins?","lần hạ Krampus"):gsub("rolls?","lượt quay"))
    end
    local name,total=lower:match("^(%a+):%s*(%d.*)$")
    if name=="candy" or name=="stockings" or name=="ornaments" then
        return lowerDict[name]..": "..total:gsub("this session","phiên này")
    end
    if lower:find("|",1,true) then
        local key,sep,status=s:match("^([^|]-)(%s*|%s*)(.*)$")
        if key then
            local name=key:lower()
            if name=="present countdown" or name=="present event" or name=="festive gacha" or name=="christmas" or name=="tree elf" or name=="krampus" then
                return (lowerDict[name] or key)..sep..(lowerDict[status:lower()] or status)
            end
        end
    end
    local field=lower:match("^(%a+)[%s:]")
    if field=="fps" or field=="ping" or field=="ver" then return s end
    if fields[field] then
        local value=s:sub(#field+1)
        if value:find("^[:%s]+[$%d]") then return fields[field]..value end
    end
    local money=lower:match("^no quest[%s·•|:]+[+%-]?%$")~=nil
    local session=lower:sub(-13)==" this session"
    if money or session then
        if money then s=s:gsub("^%S+%s+%a+","Chưa nhận nhiệm vụ",1) end
        if session then s=s:gsub("%a+%s+%a+$","phiên này",1) end
        return s
    end
end
-- Preserve whitespace and markup. Never translate user-entered text.
local function translate(s,rich)
    if not s:find("%a") or s:match("^%d+%.?%d*%%?$") then return s end
    local function span(value)
        local trimmed=value:match("^%s*(.-)%s*$")
        if trimmed=="" then return value end
        local normal=trimmed:gsub("%s+"," ")
        local lower=normal:lower()
        local out=lowerDict[lower] or liveCaption(trimmed,lower) or translatePlain(trimmed)
        return value:match("^%s*")..out..value:match("%s*$")
    end
    if not rich or not s:find("<",1,true) then return span(s) end
    local chunks,pos={},1
    for left,tag,right in s:gmatch("()(<[^>]+>)()") do
        chunks[#chunks+1]=span(s:sub(pos,left-1))
        chunks[#chunks+1]=tag
        pos=right
    end
    chunks[#chunks+1]=span(s:sub(pos))
    return table.concat(chunks)
end
local active,vietnamese=true,true
local tracked,targets,connections,pending={},{},{},{}
local function connect(signal,fn)
    local c=signal:Connect(fn); table.insert(connections,c); return c
end
local function isText(o) return o:IsA("TextLabel") or o:IsA("TextButton") end
local function textProperty(o)
    if isText(o) then return "Text" end
    if o:IsA("TextBox") then return "PlaceholderText" end
end
-- Coalesce updates and use a limited amount of each frame.
local queue,head,tail,busy={},1,0,false
local function apply(o,r)
    if not active or tracked[o]~=r or not o.Parent then return end
    local current=o[r.key]
    if current~=r.shown then r.original=current end
    local v=r.original
    if vietnamese then
        if r.last~=v then
            r.last=v
            r.vi=dict[v] or translate(v,r.key=="Text" and o.RichText)
        end
        v=r.vi
    end
    r.shown=v
    if current~=v then o[r.key]=v end
end
local function drain()
    while active and head<=tail do
        local untilTime=os.clock()+.001
        local stop=math.min(head+39,tail)
        repeat
            local r=queue[head]
            queue[head]=nil
            head=head+1
            r.queued=false
            apply(r.obj,r)
        until head>stop or os.clock()>=untilTime
        if head<=tail then task.wait() end
    end
    head,tail,busy=1,0,false
end
local function enqueue(r)
    if r.queued then return end
    r.queued=true
    tail=tail+1
    queue[tail]=r
    if not busy then busy=true; task.defer(drain) end
end
local function untrack(o)
    local r=tracked[o]; if not r then return end
    if r.connection then r.connection:Disconnect() end
    tracked[o]=nil
    if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end
end
local function track(o)
    local key=textProperty(o)
    if not active or not key or tracked[o] then return end
    local r={key=key,obj=o,original=o[key],shown=o[key]}
    tracked[o]=r
    r.connection=o:GetPropertyChangedSignal(key):Connect(function()
        if not active or tracked[o]~=r then return end
        local value=o[key]
        if value==r.shown then return end
        r.original=value
        r.shown=value
        if vietnamese and value~="" and value:find("%a") then enqueue(r) end
    end)
    if vietnamese and r.original~="" then enqueue(r) end
end
local gui=Instance.new("ScreenGui")
gui.Name="TinHudLanguage"
gui.ResetOnSpawn=false
gui.IgnoreGuiInset=true
gui.DisplayOrder=1000000
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
gui.Parent=playerGui

-- Restrict translation to the target hub. Common tab names alone never identify a screen.
local anchors={["hop boss sylphin"]=true,["sea 1 island secrets & live event tracker"]=true,
 ["discord, server, shop stock, player"]=true,["story, npc and repeatable quests"]=true,
 ["events and candy shop"]=true,["boat, sea beasts and ships"]=true}
local navigation={["blade art"]=true,["kinetic edition"]=true,["secret quests"]=true,
 ["sea event"]=true,["status"]=true,["quests"]=true,["farm"]=true}
local function plain(s)
    return (s:gsub("<[^>]+>",""):gsub("%s+"," "):match("^%s*(.-)%s*$")):lower()
end
local function brand(s)
    local clean=s:gsub("[^%w]","")
    return clean:match("^sylphinhub")~=nil
end
local function attach(root,items)
    if not active or root==gui or targets[root] then return end
    targets[root]=true
    pcall(function()
        if root.Parent~=playerGui and root.Parent~=gui.Parent then gui.Parent=root.Parent end
        gui.DisplayOrder=math.max(gui.DisplayOrder,math.min(2147483647,root.DisplayOrder+1))
    end)
    connect(root.DescendantAdded,function(o)
        track(o)
    end)
    connect(root.DescendantRemoving,untrack)
    connect(root.Destroying,function() targets[root]=nil end)
    for _,o in ipairs(items or root:GetDescendants()) do track(o) end
end
local function inspect(root)
    if not active or not root.Parent or root==gui or targets[root] then return end
    if TARGET_GUI_NAME~="" then
        if root.Name==TARGET_GUI_NAME then attach(root) end
        return
    end
    if brand(plain(root.Name)) then attach(root); return end
    if root.Name=="RobloxGui" then return end
    local seen,count={},0
    local title,nav=false,false
    local items=root:GetDescendants()
    for _,o in ipairs(items) do
        if textProperty(o) then
            local s=plain(o[textProperty(o)])
            if brand(s) then title=true end
            if navigation[s] then nav=true end
            s=s:gsub("&amp;","&")
            if anchors[s] and not seen[s] then
                seen[s]=true
                count=count+1
            end
            if count>=2 or (title and (nav or count>0)) then attach(root,items); return end
        end
    end
end
local retried=setmetatable({},{__mode="k"})
local function schedule(root)
    if not active or not root or root==gui or targets[root] or pending[root] then return end
    pending[root]=true
    task.delay(.16,function()
        pending[root]=nil
        if active and root.Parent then
            pcall(inspect,root)
            if not targets[root] and not retried[root] and root.Name~="RobloxGui" then
                retried[root]=true
                for _,delay in ipairs({1,4,12}) do
                    task.delay(delay,function()
                        if active and root.Parent and not targets[root] then pcall(inspect,root) end
                    end)
                end
            end
        end
    end)
end
local function observe(o)
    if o:IsA("ScreenGui") then schedule(o)
    elseif textProperty(o) then schedule(o:FindFirstAncestorWhichIsA("ScreenGui")) end
end

local rgb=Color3.fromRGB
local dark=rgb(8,15,26)
local blue=rgb(183,72,255)
local cyan=rgb(235,130,255)
local white=rgb(240,249,255)
local muted=rgb(139,165,187)

local function round(o,n)
    local c=Instance.new("UICorner",o)
    c.CornerRadius=UDim.new(0,n)
end

local function edge(obj,color,thickness,alpha)
    local line=Instance.new("UIStroke",obj)
    line.Color=color
    line.Thickness=thickness or 1
    line.Transparency=alpha or 0
    return line
end

local function gradient(obj,top,bottom,rotation)
    local g=Instance.new("UIGradient",obj)
    g.Color=ColorSequence.new(top,bottom)
    g.Rotation=rotation or 0
    return g
end

local running={}
local function animate(o,d,props,style,direction)
    if running[o] then running[o]:Cancel() end
    local t=TweenService:Create(o,TweenInfo.new(d,style or Enum.EasingStyle.Quart,direction or Enum.EasingDirection.Out),props)
    running[o]=t
    t:Play()
end

local function cancelAnimations()
    for _,t in pairs(running) do t:Cancel() end
    table.clear(running)
end

-- TÍN HUD: compact dark-tech language dock.
local TIN_IMAGE_B64 =
    "UklGRnTiAgBXRUJQVlA4WAoAAAAgAAAA/wUA/wUASUNDUMgBAAAAAAHIAAAAAAQwAABtbnRyUkdCIFhZWiAH4AABAAEAAAAAAABhY3NwAAAAAAAAAAAAAAAA" ..
    "AAAAAAAAAAAAAAAAAAAAAQAA9tYAAQAAAADTLQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlkZXNjAAAA8AAA" ..
    "ACRyWFlaAAABFAAAABRnWFlaAAABKAAAABRiWFlaAAABPAAAABR3dHB0AAABUAAAABRyVFJDAAABZAAAAChnVFJDAAABZAAAAChiVFJDAAABZAAAAChjcHJ0" ..
    "AAABjAAAADxtbHVjAAAAAAAAAAEAAAAMZW5VUwAAAAgAAAAcAHMAUgBHAEJYWVogAAAAAAAAb6IAADj1AAADkFhZWiAAAAAAAABimQAAt4UAABjaWFlaIAAA" ..
    "AAAAACSgAAAPhAAAts9YWVogAAAAAAAA9tYAAQAAAADTLXBhcmEAAAAAAAQAAAACZmYAAPKnAAANWQAAE9AAAApbAAAAAAAAAABtbHVjAAAAAAAAAAEAAAAM" ..
    "ZW5VUwAAACAAAAAcAEcAbwBvAGcAbABlACAASQBuAGMALgAgADIAMAAxADZWUDgghuACAPB0DZ0BKgAGAAY+bTSWR6QjKiqmUurxUA2JTdse9x+IyeLOrN0h" ..
    "gGUSeF1Ft+S93tv/yfgfwzfV/UD0wLjm5+Xntfof/UmfMP/4F9fVb0v+3/pPSf477ivh/3//O/+P/IfKB/Q/+/+w8ZOzf2+9UnqT/3/6L84PmF/xv/n/rP93" ..
    "8WP6D/qf/d/m/3+/8/2J/z//F/+n/Of7f4jf9X9tff3+635Z/CL+y/7T9vv+J8P//d/cb/nfGf+7/9D9xf+d8jH9b/z3/5/2H/T+Or/2f///4fEj+9X///8P" ..
    "wd/uz//P+p7wf/s/eD/u/MF/T/+l+7H/e+Ev/b////i/9r4AP//7fnRH+Gf9z/seBz+m/3/+X/0v7E+sv5H9u/sP8P/o/+t/jveW/5+qT/7f9r6pfzT88/zP" ..
    "8n+9XuZ+1/nL+bf1P/q/z/sKfkf9U/2H94/eb/Hcyn0v5Xexl8b/if2b9Tn9X0r/dP+J5wH/p/x/vV4/VAz9m+rd/u//r/jeuf9I/43sN/zf/A/9//MEhl/0" ..
    "1chOoqy2nBxQJPW3lXo+QYylyeowEt8rRsZ++6YLGvuN1br14uRxZzM0t33DbInowgJjM7PqhLfSOiwiNTOZIBwzOZ2W3ZXc9SYgG78vXzMet4nnWPSmhAMn" ..
    "lXo+Y5V7fQaw1mAmVPOeeIphHDOrX70JjPOz/YK8Na59s2EGYtO+y8N0/7oV1bBwzQd75V8x3ppir5nvuo//DBNnBowEt5Sk6bA+21t6cNLjsKkexqVTWFQx" ..
    "fpE9B3mnVH58C8A16esZc0cUDuqytR5FL3NmZARAwCIjbNc5v6hEYVa9yWaargiwZTBLdll6GqRQ/3UR2BEBoBNfYLJHrcQ9zDlSlYrYdbcdM+iVSBXGMCyf" ..
    "hw1KKapNPb6VebSPEWPrjqX04I18YS22YLb3xnxpmAUtwyQZkr/6vHun8dTaiM+g7Xi9Fd3PuDk6U8hkmX80FIb8xgGq87b5V6L+ZLWXtVjvF8gT/wxuOO2r" ..
    "NG1YoNUHv/vSJMIdg4ejOqlwQVIHoRoDEqs31fcnOauq9/h7jBEY0Rek9gY77WfwM6Ts5Zh6OA1sGeHovpHQ3m2Kw4Q05KaedFLA6bkTXrm5/nEPa8bJcq2L" ..
    "8UJcIrSruZmM/9omRgDGo2dVFvkgqa00Qny2wZUHv3in2O5g0oOlwZ4xo+4SSi5Ky7zkpA7v/1joxy/X0h18RJo4HWRFBVJP0k3GwFJ/jkGy2/Q0tDKLRP3v" ..
    "oh/yhamsoKEbFTvL/28oT6BW8UTXmIkLnaL9B+wzX9F/TLUL9vZLZ0U2ehA1HVQwLHK11OxwnogWGCjkTVDbT+zkoKP2vifsFRy2JDxPX64RGDMT4tGgx+m+" ..
    "0sjXLk9lczuR/lBar9eq8GJU7MlBop5Ibmpqn+uoz1Lfa8ykaie7QguOXgXkUYc38PUFJqUgJ1usI7SAmc+EtvVYdda3Dsb6IrBpGOcAij3/3fAlq3uR3SJs" ..
    "ppt8zxfaQbkDIqgR872HU7fSP0/vwrSfwkkN8bryYIyUmnGm59oIV5wu4dY1tTJ+ULTngtCdjP1PbHNtKC/d7+dF6vC7gl5puQCy22zVz7vd1lWJHG4Y5dsC" ..
    "JRYh0uCkvKYz3g9zdcZQOYeRHLlgCLc7DCSRc92kQziakdRc5ulsY/d/AqOgza0ZQ7tGgOSHXjapwgcPZ3NQtKOX39jDchpV0pqWmVxAtkuG3rKRTjvTu5Fi" ..
    "3kg1mGZxHAdGe7Ye2+LlnTWOvLGNz5/L6cH15AhnocNfHW7XaudnJOh7HAJ+B4o4sbLJ8WV5oxgcoE88hSt7fdP/IvZhQ1iRJQe/tWYQLOEbVlG7YwxD8WPy" ..
    "bCDjBuf8o22SPAaTBYYXFmR54ekssHiXP9M2lrZtaevkBmHVpZjXgBCAEg+IIBu7zJIJ0ROO4fYjcq7NX4F57hfv/GhlyUtJ1+AMmCjBOMBtV5G9pVEtTt5x" ..
    "Q2YAjhog3xpDb8gykp0jIOixQqyDyAt0ilVmndy/jZx0emKrruqvWCf/5/LJvtGMV9+dK8ydiUKgCV2ZNQHQCtjAQCqPwRq4zh6lya4/xaFPv8LF0/IA/8XX" ..
    "ACH1+tl4JNPY1etOZp5/S/oDeCc/4xqBAYa6SqUfZdp2vz8ejTIsLped22xokYtFxCW/MzTtBfEJ3MpZFB3tHLI22RkyhNzQVLGwsLPS4egz+fu1a/zwIU4d" ..
    "gwD8YDDoiSVJ/Wk/nLyg+XQecHiJhIZpIcmYQV2MXz1rJYuY2vk1Mt3grdU7tMpzqiUSvP+7yiIWsXYtNhJBX47/I+xVCWdJz/x04qzATv2SWWfDlcMH6SWX" ..
    "pAG4Hu0YlItkQRN9sD/7HuPz50011Pxaml4VO44yjrdd2TPe+8RpPrc8eEGXWGiM6Xe1u/vVR81JG5jrihuKQi18tfrGbgr72ox68U+HuDX2r+2eve3LcuVq" ..
    "sHsDMTv7/+pN+zhJ1gsKeqC8/orxyy6QB1c0TrK1bsh1U6ZtfCD4r/4tYBJQAbBKR4M2orNe9pZettVCkOOm9ydx+G3KdgRigytlDdPyjbYOWO1nvTdXXM+8" ..
    "rALNvvMZro/ob60VQ/MZ6OmSZiMg34QtPQQWm3zbMIxgQNU8jz6wQDPv/TOw7Osgzvxkv77f/qwhyR+UDimNF1ME3mY4LATWzZEikwv58F/tP/MXp3T/NjH2" ..
    "ojC7U6XTh36JibPFi/cF+Yw5AfgAcMukmUzchd5ZuEbOG2aqDKzRSKGe3TecI3plsrSzsbINogbD66cZeyrHys8a0I0qdcytTLBUOpWbtu/5+c7wGkj2DUvQ" ..
    "NKs221JdxD+IuhwMYyZ29f1I5xUwGGT3wJ3XScf+8mUevVIDZixzjNZKIEvCLhzzidhbCeRqFNeeIe0SoElxeJxdV7Tjc7oRvuGd8XOPr1jtZ6zZytUv/GUb" ..
    "bByxei05WiNJOe/qgAH4Tcl+TuzyTWYLpqqnMIjDa4T4T3drnZWEHxQZMSJOo/QfLOjMSStwjOLiWO46x1HqB85u9rf2yyNk9ddKJSuPpti8qc2yhngf/+dq" ..
    "kQCqV3mKFTDuyMu3Tuze2w6nkMCzUOihcHfEf3NWAzBpaDaOVZj/wGpdNxmtRbhgJizenj5oJtu1QHTR6yzzENlUJ5snRoMXsKiJnw2tgRSKpmyzwcDXC3Wr" ..
    "iyYyIbv4hApKt1ktT5zdsjfWFlBvcCuigIAq0Xbp62VtPdPP28Qfnw1TvTQL2Kf4ft5Y4l4j615zp3c08GsrvB5ErJcMmpul1vgqeAUd1BD5AralrLF/gP//" ..
    "86rX/xMvb3vgRh8RNp+M1jNSMh9uPdKxlRpnsBBC3tklVvneD/XcM1eKU1bBdFbykbugJQ8JS2r52Ba6aXrbN+SMcXMCvGM0Vq6pPqNt9YN4jJtbU5fS8Npr" ..
    "ki6H+lFJgrAnlh/2lHq73oJXGyZi4voIXpeIprX0nJim8vxZxq30jXH2DitHrz+bVvqSbWY5CweBW+xVaMOMVOz4Q7K+U592/uPGpBJDdNJaSOpOHIlevSvf" ..
    "DuyBL6VYxceK6fJdAtH5/LoP+M1ySvw0qHfjsCe5UmmqfvoHpK6XN3zyXnGq5C+qtKJpdOKvSL2ZZqfvaEFs8SxZZ1k6ph6flJFB2m+wYDfdRl3h+nYBRyt2" ..
    "jxhaRXH58DkICi2+CEXCul4EE/XAUpGAMBnSitbk8VElaqa734BY488m9jd2wW+4rZJd4QfySevCff4pJZQllP4CMos9J+T+/bgNJK275DRH4+Vq66esatxC" ..
    "vZYevzzGkhENc9Sox/+S1AJkVOhBFTQDPAmWjFSjlRQV7Sawr3+PXm9yLQ01qz6l/F8UQ+00Fk4cAoBO6cresPY8+BSPffMepaEsT72Rd14VwJqDKfPQxf7C" ..
    "Rc9P//9G3g7+09vEiM3R1A8XoiiIvYwDVPQvEY+qyh3J2EL2Srbxyd0GcnDNS654MW51s/QrAYz8EWZLKMZ7Jn4m6bOrwVVNo6ug4lEd4p0y2Q47DxLmnQ61" ..
    "W3S9nsNug9rR4UFow5Dp0t7XAe9oxgyL2BSNF3R+DKYXw1VEb1Uvv5AymgFn9/BpIGaj5IDVPkE//q5PjSHW30P3+fLFDg4XGnd8Cz/7NT3jVcLbkSn80soE" ..
    "RJHNhmUgUyGgYTM0qLudmhg1h/yjbZA2g5Zpg49NhAswoqzHd+jIgvwoNBRdfHStT8//gtbegJsoaD2iZLsB0m5Bc9f+XJg2+lLnsLXNoZOlQiHGOUe6dlwG" ..
    "Mw7pU4E2OJ17BbEgGvzoLN1Ic6XAs6vFiwI3wtrDAuhe2ivvjbk3tbesCWVGQyaoK563BBGquBl//6k3kkQx659GW39XG0qaZ0zVsPU2obIR640MUVr+BqQ8" ..
    "B1JPHNIbWdXdx9bsQPN6YUON6PNToE6ZVDSZuta4+w6aTUXoKFLF25o+9SriPl1DCwA/SBtxAWd+XMXJAHxO6el6WuosHfNTq2WVXlFVy3iZlyTub1edQhup" ..
    "s5DSNp7tnAG/a39JEY8Lmru0mjDhoHgI3mcKk88ygEyvuPRIMvDGgzEjqYKQoD3G6QqcrWarO5GEuoBHgHSaf2O5sXPUwBMXqNaayAvwEdPJstgPDjZjd988" ..
    "TZQ/0nWoNYi32pBF+DTe2MvL/ChN52ZyXCcGXE79qpemv9p9NIXtQ1CnJU96/Ft8RHHzV9DZ/fw6IdSojAchF/hQb5auNDbYCqZy9LmqXQr/9SXrr/viIOsI" ..
    "XBl/hFf/39eF7Q4breK+VY/6l0WZjLInHKIcUlCleyYg4hEXwYdoy5fBevGWpcyqo82uGKcQGJ3ndpLRSKlACa53nGan+ehLpvaUsVVRNCuW1WqFDJcRkwFp" ..
    "e7IgErlCx7Xgg7VsGEIX+Xe5ToOF+J26ZpD9FvjuZ+OKkQa0IFw2j9Wwm6DrGTfi0NUGsg8x2uNORfn/XNL63700kvhTo1C2nYKM5ghoP+in37zkXb1FK0yX" ..
    "yL/jevF7CHrCTRuNj764bS97SXZz0R7PLL+byzBAX6hBXEeA6qnbmLf+84KbiavfUYSHfcrdjcGezc2fKq4lxvHELp+BIqNNfhOJWjk0m90RBoqwIcqGhl9C" ..
    "qODpnIyrpwnrXEX1Jvjl2/BZzo0f5Uy/+LofYxNlZCx/teoqmtP6sJdQoL1ga23Qg1eIj+LObHGLW2F6cKpACd8v95Eo5weqgn177BPPMn5sir0OqyzQkiAv" ..
    "0GIJjS8aVZmoTBWkfLfb/MbTgh8KPYb3XYZh9J9YuqNtsnsAAjS13Clv+A4w9k2KLx+4EQDKF+g5UaFJaRUZNDSbZA9FwycNY3sTe7E32cXMP3CNmyVLicfR" ..
    "HAHvWcjPep/+rs/uCvOoa9dSVDdeGhBbRw9GiLeuMNfaLdkrnPDOAlfNfEDCQ4Mx+OANDheeCONY+XDYvJqZDQJo2j9rOtrR0HEbDSQWNn9xXoVTQ7eg4Bzf" ..
    "bNrE9FX+rGMQATKtdbx10hSVdagomadB6xjqSJqZR3sZYe+7mkZSFwuKG0j6Xd4tt2eJtZ+pmwPUwvevT+hqR4JmWOvySb9JT9Bq99tfaHrLOEqgF3GE6R80" ..
    "DiF1u5qH5ulNljDDN06E7pY53xY9SJKf9PSP80p++N4TKdcjWnechMpsaR1+bJhlU6pjZ1H3rtBbCDqLrUxr7BegFWL27i73dNU11mSSvFktPVuA+YKmAEht" ..
    "PK2U1iTCe+JP3wwsmge9t9cbeMHT42VVZEnmhsKJ9ccOf6iy67K2XvuIVDpIVbrT7YMaHM+poHuGYQHEPC0fJxzfnaLS6SxrMmB/3vSji1ny9sULFsqBN0Dk" ..
    "AzdHgVc/s4yjs8MCSLJpoHTeUdSyAr9oFFkYjRjI0G0xfswdxP/JPi96YzRLzFepG9ETffrJf8j5pbQi0OODC00PZZMM58Ayw0wjw1v5X7cl2AMcbGBPaRr0" ..
    "yGVp1Qcy/Jgvgb7nMVK6khAQVuSXWWoUX6g4mTLGHpLDKPKUkrB98IUVS9gbDY/Em8naKlOAdBLxWhN/gb65BtNUxvVRVHXiWxM9G53B5q1ckjWlpO3gq+SD" ..
    "K+kDTQ36RSvbLKdVCiapIiDthZ2HM26ACAjtVX0drsORKUcXWV8EYJHdQas/kzpPvaLQC7hqfHm1eO/Or185z/smlvE/Z09CBOdkqnmPiDKCIE9irHm8klqC" ..
    "ayUOn+73i8dQwmYytjwSAHQae7Tk3XY752039J3VeKCRVcjhow1QBl2qmFUUyXQTN191llozurKVICQP8p0pmxkuNVVuvzQuHLs1qPZUmE4A2VJlH42iT1VZ" ..
    "8b9jZSsirKfMh2pnAxS61mFRH21U0Sy6kXaw8JR+TlTh553r+07mP4jsp9rD94d7YmqY0KeyGFagc5SqI3s5VZWSt0vMrhoyQK5TX7HScXN6QlOrc7PYasS3" ..
    "vKLm/MHWtxagOU5xbXc49Wx2V5+kHQnyXwJbfCI9UazVjoHiBCzrRYCjSMPbQ4t4FlVezh2cwl59sgQFJfzTUFkXbk36EPdbYnflZRPeuytIJavHNGXxTdVF" ..
    "vi113LX3rjKZr6fLbbfQtMUWndMyjI1Nd06tV+EDS/+KHv28dYVXl9kKOK+OPv5cOymVfyT1+Vv6MEtWvJhevcN8ciWQp54C2KEtvSXj09O0stRdHUQX3OIk" ..
    "rX5NV4OAgQyPQK8Atfx51nc+bVBmIwWeqXlDXU5xVYLTJh3C94bLaUPTaBCLm7HhJSCv0eK1SmOLPEdYqTfoOdfsRfu47RfYJLFFzyYm1XZU5sg17f8DWN/D" ..
    "jZx5gPStEI/nutmB2qBBkgeGbKi6NXbiszBy91p4/7qXLHl1fFNPGQuoB5XJBCJnagObeTimtcC1HASJpS8apxWxUh9tMWaXy/dZwAAqIg70cbc4qZzH6lHm" ..
    "SBNYSUpmtaPnV0yRGcHvuqdnJO7swG20wdv4ZHTaUNLT3UhbTWI6x3EXpar1yENdSB3+4sb0uU7Wx/p/fSYTZf5Dqhf2uZHGP/7SHSxUlIww+9D8foX2LPNU" ..
    "0ubWfLO/3ZLdnenAbkdew2xtew1keMPVkNUrei5s7kJ17/ihA4e+x2HRYcN7FSIgbGSSeb8uMZ6B1hZAQsCST7lBx2ap68Qn65D3C6oHhC0rEaF8wP++FEat" ..
    "BoFiQQYOVBAFk9UxXZQT28zrgp2/w50qYwlu/1W/XGbcw3AR2BBxNWk1poaVvLVtkTrqXeq6hk4IYa1YKXWTfgK5JrhRESFd82cRew7doLV8lxhlz7EGjpR4" ..
    "8O7pNmqmeRXUZlmN/l/ytKW33njlav5TkYDf9NIHkMF5pBrDBU1MzG77FGZoOj7JizWO54Gaho97e7METX9NZ6nIoR4XsCq/P//9x5PVXDPvSznoK5KxNvT+" ..
    "XJ6EDSkA7ZIzQVG6QMAJWyKwWvLwJ5JhiEVBoVy2c5giKsuZ3W1Ouj725r79ZRZ4k61HoORxslayAp3aHkFEzRAeL9kgNmVSn+Qr25nAUKVzGagWQ5F0Xmyt" ..
    "Q8sLtrDjz4c3Eb0U8Ausu07XlE7UZAHiiQnV03P5m91kvJMRj90aeVpIU/4vM1rMUj83BnODx0VUnpNGinf9PpRjnzTeNIoFjqA7/WIiHzo6ObpHPWGqVhq5" ..
    "ubXc4n/P0E2F1SgYHUp5jLDsH7orOx34WwHSQqL5AUQZlCeiDmYWbmLslC4DC2+ItJ4unMMebpTUYQ5Y7YmzV+BQYLZsHKl/mm3GfcfmIJB/p++Ut2dVh1or" ..
    "qR8A9Q2pHzd0l7q3wEeShqnF5dUDV0RZdEcsGZQpp9zWDE8orikGaVHMXb0khjn8zQce011tRnQQcpXeICE5ZeQECkMpRJP0LZae64DshzObjt+maRcuO7Ur" ..
    "98gSMM5uINYKTKfbivSlkcKgIEXlzXipcyHvAMmj0ysAwWKeHU9T7awHXXKkd9fejD5RqOORg80+cIHoKQcIilOsb8tiuh1DbYq5EvM1QgAkO9Cnj58Xa0Yx" ..
    "Xe60Oh0Bs10Jl12XtBm3OJ+Yo15P/evXKfpsz+WxuXrTcEQnZijw/ARCUsog6KzMl9oxrCNA2r7ixG5mRsv+N+uFAQe+cXd5uCTF8V/wALTt7mnw/PbMdlOv" ..
    "my9TwzFt0P729ylZIJpNPT1HlJAV6E5CJpPLAkO3Y68hkcHunCcT1Rym+HVlja4v8MpbcBUJrSxngDDcVY8e2ubGd1Hi6cKghIsNKdtqPHdn9witjtgAJZpk" ..
    "IG9Y5/vz2KHKrExS+Pqz7POH7JhLpbwG8cUaCY53I6X9I/0tl2P3jW4A8gnZ8vsPAcGY/aNvN+zZm0Qi3LaciuB9DRGOxIKOy7cOChocpLd8Qdgdo+db9Aed" ..
    "zrNWHyTVnrT6SYDC7QNXwVMi3XsC91vMUjJnXNUiOQ3as0q6pzfniCkTU0Lg5pP7qyaYQZEAe1u4moof0fN1qv1GOaLIZY0UuL5AsCpGOrut1fgY2XG2i+2P" ..
    "HkotgC+CCkfgU7BMSmXg8kR1H4QVaJ0PRhq9I3CxMkMDxxcDQYvjGoLs/hTe3zwKO6i1kHuof0OY+3VUM0wpPcTlPnYpmh10kfZh4LBYGzbZC+Rf7+b342pl" ..
    "Ailpj0XuNHT31oTkEKGSNjng1b6NtW4pzpui6AAyaorwQ6D7t/MmiZTRs0XQxZSqMApF6vtWysla5jVL7anEt5ppXiD+ClTkvpK4y/8IUuVeArih3D+b12Sf" ..
    "Zbj+28WQ6lQRse+4znzcEChSpV7a/P+p2UqXDnrXePEg7GgHOik3D/JA+tVxtVaH/AErtTISg2AnzwlDC9OdtSykGhh1bp/sDKCYkISJPi3KcSUA0+YmF7Ga" ..
    "vlBAogy8OGwziZQ/p3m+CdVuu/u/otp82WRAmCRH8BvYGZnqVXTWrqCjRlnfpbk5SX//WYZZeL1xk6zE3AL2YUO1lyO5JWhdhK+7LrsulU8Py41OOD5ur/qm" ..
    "NnD5UuMnRwZm0NysepJ4vnwr3p+IQD+XLHKPDtWChvbhXP7zUIHZQTSZe7HqPqDUwrunXpl7WVVLI8cz6ESuPYTNkhoxbtEq2tEhf8eMHGI0WPqQtF8XiDeQ" ..
    "4Ww8BAlQPt3JGSKyDhg6bdDq4qo1L77UhaDQdIC/JPnEZjzYAI8Lvj84enTVXvGPIgzzzjlArTz4qlLdCInEo7C8DX2un9VfSL8rL5Yc2Y40kippUHjqDsoX" ..
    "Y2PRbhiCPg8aF5AuVCf5I06gLn9pz8IFdQEUQEGW0KXsqOs8QQ1gwk4SVdTcI8O07H+pSLeTHINPXir9wLqRwkuIbmd0ZrXKRMHILknxQjgHJjLF9WvMIHjz" ..
    "HqgiCvtkLSkr9WL6raf4sai6Wfz1zn0vNRpOMjDlqIpez64qR84bjoY3Pwo2tqfXJNYaCftwagkjLSW3pDEMqZfsxwYhyJh5B8hIIJfi85dLO6SnJ+VRC6JI" ..
    "lY/+TFWMyJ9s24kxSWUxAcaDvFpX1E1/OZGk1pLnn8g5Hxhg6nARB+0QbZaA0MjIp285SRDBG8kqHeudCm6EVu0ep4NmgRbYun66Bq8GoTQpovqtVEVYs46T" ..
    "IGoCVgBmQwdAInu6Kdp8G2BoE8vdyJ/s+ZJR4BJ7vTpIwVlKOpA8Ci0PMqVjSyObT6mUngLWc9qy5KkT0YRIp/gV7J8+gT5PkNiUDcXfodHC/5APU1b/t6Wu" ..
    "DydUAY14gBSHx6v7/4Rvh19Jt5jVgvT6j65anq7GNroU8jQSpn73yyxJccXSFOANDZ5TbPaoLgYfUQkkTGh1QS53B/m6va6UJ7Wad6/88Ey1p+ozeT7F7MMX" ..
    "Swa0dQbfMuxvIyPo8j5FtFkvD/vGGrEpxhQSETRqJWc88TdLMRC11ykBNG5TlOywAfy24hVxOUdkYmwczDOISJ3/La7qyZEXtaBZLR+Y5aiEuTFIuy9S2NK/" ..
    "7i4ttmzQ56lvLrxZ+1A78gVs4GwwjtwGQHf4CsulK6J2x5x2lrMoKXWsDXxCjByXd1cRHDiLyFY3TZtCG7H/5c+nrqvOBVaNkbXPNXT2ccF+kPB2mZIPKMnd" ..
    "3HTTcEIePl6qaeAOsmrENzWhfny5shhoLTYwwWmgX9nb86XY7iKfw2HQILQs+k+ZHj0Wp5AMibwdKOmpgg3z9hIBaZobaT/T5df0aFYZS20OUwQSlEfpPqxm" ..
    "ZLotKlcoI5A3UA2070CH30afiUUbLnj1se/Aj0HmQLggYyliRTAw99iHqKJl8TdatsLiM6q2kQWv0CLtZUuyIJmQA1S3BRbzcG45nqx7N8w3cv8/p5WCoRMw" ..
    "t8vLp1o5U9O5UeVMUwY4KWHSDNeyAIflhMWhZqukgnNVIgx5dFHVBwTaGuwLqN6l81AMwgk+O19lISATnoe8uwzmwIqJxz6TQs2Y3yd8SMPLJQ1kXlDz08hQ" ..
    "Cy2Wh5qR33Lpc2C2e8CoXY5lsUqgnAfIVO9AELkuVSNPMtw63Vs8/Q2feaxyWKla3XD23fJjSlNivF8mRAUrSg+Y6hxR6axCKvJ3c5w5O31kFUQjbEuJudu3" ..
    "PTwr8mUATdoJRrcMPdgqDftJlsE7H+OPGphYoDZlq1f565GcruNS5sp7VtaWQ2DmfvNVs+Htnw9I0CRq4EVV02G+vXuKBsSkqz/uKh03uWZcr80CysnLgj+u" ..
    "NtL6734NhJjHfgVN1ZeBn7slevKqSjO9GsItnY5oyB84KmmYnx70DdlkmKSTbehe4SaXbjR42i5TzuaTOHJXxBcp53uy795Mbvpq99siAL3mWz329CgJtAS4" ..
    "R80gMbH+PnxNnBxdM3tKMYlMwCdO4LQGfWV8UBH/p5/151gp2Ju7A8pkXi5um0sYijL1bbSwslehTSCfCcSE1nkxDmGxVIzFs3iM98g2r7c/muFE7yaenvd3" ..
    "XFCsgD+r8cbUgwVipQntk/f7dAwinGigiunALpzIWe0f+Ev4oaHA+NbE+RW3o7UI2396A26I0QpNa0Q0F1dhLhcIPZIcYo8I4D2pGhvok3qGg9ejvxHX5H9V" ..
    "NwU7P/Lqc1J5XdxTaLZ1C61batR5IQkwf3J3i7AS5fRnPjUZQJoHvjiwRKFaaP/FlMgq3e4cSleWckK4fFBscpKXDRhNqt3uRmUEnHKtge7FXlMtE6Lb10vW" ..
    "hOYpgqknM+FnzAAR9lRtDKsREW9QEw0ABfWWSvQgD2Z0RWFnVxOWFQzebiouvHCoPFbzavO/8TYvyuDx2t2mtaTCSfKvFxZZGbIRfZ/naVgR5iuT4w4UYGeT" ..
    "5bGr2SCiXXLJgO95mn0ys1TMd6RbBtElMN2ffFrRndGbZrm77tRImhNkeWGViJRvpw/sDpBVyuCfc7Y1EDbDsz9YPVi8Ebp/LQ1Lg6MxFbVjzw/FBUiH88/q" ..
    "r1WCZdhFIcgM+2ezZHifT7VtdV5BmKF7Eq09CKEV2Q2GuAMYRrFd687uBEUmqPV3qOZv5O/DNE3sAZX/+quMSuqZ7cPJJe84AWit21qZ4hjLZtnzugfQuObw" ..
    "a+Ryb+gsjNPkV+QGrGlouYfm00k1hTPbGbV7tHOre4LsHakK7r4qdfBGEGHmVPhCjpmp0VuwpU4tFEo9IH7+UfcAtvZB5ufHij49s4OqDaoygJ3u5tr3G3bV" ..
    "tmDfHexLCDj8Hw5943odXq+9wm94XCsEFl012v98q8dYjK1aUNtKCE8JAqtfgILAJ4ayGWG31Y7MSJyC609B9lKZ2Y3FcgiVDc3tHlPt3QVWN7k/qovgg2Va" ..
    "iBDC8XNZlvWvf898hizlIvYPinohV963kwyo4lhOSiTk/kdJgHAqvvkp8mxcZeMcAlHR9zQxchkKp0CSgD9Xf5uZSxK/WEtNDokwvBdWrZVIted3tKT3auZs" ..
    "0Hd1dVmw+KIehnmN9lzejEw1Lv/6iSctzRw+3og5Uw90cc3kHRwLtxMwg1HafwWHsTJdO1L37H4oJgM/7P8Fo/+LWL/en3VRDXxDw5Mi/91li5LyFP/Oc7am" ..
    "XXqZHNC8zXVj6tMq3fVyivFMvvJ7dx1TuYedmNCzO8E3dSdeNf+sdtZOShqP+xZODSWnFhxCzYP8XlRMUScUgm4SvNpVZa3nlsbJ5Y8mZaA0OcET7iqImh45" ..
    "Ir/VkaShnRP8+FHo7SibSqxFIAqR10coOLwfdxtprB+BUS4l0XtJpx5iF/tqjCzqF+NmvzJEyu5FrcGzPW38U5UUmspqTYncZvF6Pg3YXAorg2hroSDB1UEt" ..
    "uyT13b27+txAc5wukSY7StrPekXADzMlt7zNL4XPsMBrUNKbaTBbTU/Ok2/XJF1MbZBPc/JQa1cecIvNDWdEuvzc7yTCQ8hV1xjazUWh2w1xwDSIaYcfZNt8" ..
    "V/chWy/5kCzT/HWP76xhXb6LVntM/maI9QYJGH5UC7Kam5xrB7MhrNFm98+PDjx+6psNtCTG9stVjuNX9D/PAS8K5pVms5AXBaMndZGAACKR7YDPD8/lj7Zi" ..
    "ky1uBy5Me7X1EK7Vec/1cPdD8/7TFTbe3pZbrNJiRLtRC4D86MFJw3gR1c5pvYrtG697V/8TNLAXrpKgQLjllsEueq5BGDsyJaFo9jQa3dFEcnqJSRcjeI4i" ..
    "tEIpOSRhYxTIDklzJHecHRR+ZNqquvyj99v08OBGYJh4mgCaAAv8dbTXTG6LP5h2/39zJql0mxc85McwWyKH7N3x8mw1BWZ/gr6Grg8sM+ROVGjdkWF4pVdF" ..
    "N/smFRhrTA8yKrkblFHQ+z9Fs6rA+5WhL/gA/q8JAEdtF6ECHInJH0Elbt+WJHDDDjHPz0GxH5TQTv7J9w/1fUPKzJuiBD1d1U3//1jtsf0RdofC3XCEktqZ" ..
    "lJGO6Db/dywQa5f4DL5UHWeuVv4ygNxubauNgdLRd4EIgI2dRkhX1Ssq+QTP9GeX1t09mBU0EMzJF/P7Ijx570IchS0KkImoOp/Ytlsrvr9luq92t0Mg4WCG" ..
    "xHblLAtYHYrcDDi/VbFhwqP5JEQCsekyy0P+QDYb4GDDdyTVhjMUtQtUpR0P9+VCJxEpaNHjMXXnwrBcQwq3iIecUSXIvBRdImKEYmNOwV6GGjvYVHtspFIU" ..
    "Wjv6gNWmjp/yywHNTI/BARrXZdvaoAShf9Yk0zQMMYh72Y0sQY7gRc7DqbWP4ATBR0FQ3Nc/0NJz72We9VVBJGktswe2g7O3Ra75vr1Zz0H8oW/TP3KgIrhA" ..
    "FPrTbDywSgGqDk8UG8t73hdlxudEg8uy/9OY/uyf9OxhODVy4/d/6P170tvtEY+r0B7r19DInmHhJsvaSTt8ILIRPMnamY3Dm9srFto7Q7Ygq2O/j80vuXNM" ..
    "pWiTSfvpnMSSBo/olqlMHA9+WDRnkG0aj/8w1o/EhGXIW13wB8GK0L04T6AYEaPbi27WoxMBPFLvH5SIaGT/RUWkNufHR0q+gYpXkFsJzRZ9V44K7RtY3Rrv" ..
    "XBkXaW3uYH1VBXMHWThn2AbZVabVZdmqZ2pC2K1VhKrA1UU8hjriuY0iSPT932KioXieGt6yDQRhW5eeD6q71Mg8d4tVgCQ189DkBEBY2RSsZWPN5JYw4rX8" ..
    "oEoPyTZiMUtxLFsLeuZBa/sHAqRsa6HNOgT1CZdg5wnUb0j4jptaHPgM96phOX4K4rAkoEi+2Miej6LMNxzZMj7hhFaRJ7KK9Gq0/4iaDYrPKt2BiV4Ukv/0" ..
    "EtwV0kW4TBPrpi8SMSoTpNoAVoQzMOagmEjLh4tPM8v1LOyHT8KxefIsAsnFnozxaKpSwtXxXYjqGklxcKaRmRhRYLSkvvyeLUem0FK3IIoqwLTk86knE2O5" ..
    "TUqJudYGuhoKvz7UaYVmVyciAGIw9i4//F2Q0jx1xQjA1USmMZ0Qt9Zp72xbaIj75D59Kp1bPirgfAAn/JfzWVc+REbPnx1ylt4HBfr2trC7DzlsnVMV9P2U" ..
    "+5Qz+CdoRIT/N5mz4O6E614HVQ05L9xBqwPa+GlPwJt0UJkXSrQT8/p0fQhiZvaElj7+FYRRT1ZtxmbOcFiYEmYOR5Dj/1KZ0k3oZmtBnPeX5X3G8gk19jui" ..
    "BXOdOoWI30aRKvM1e/Cxlif566Y9n3ib0TyR6mPPBP9MRqUc9Q+Q0yALcrtM7T0O9MShJN8oFdFk3wIRe4D91K4c9FDwMSxlCF3bnDU6zcizh7J4VPE0I2Y5" ..
    "Vwfv5BUvlP3qhOjQncOZaPUJe78AtuXty82lsz2afv/Tp8rBZI2qyIwN///af9/df/fj1niYpbw3lAf0FO2F8dnwZSchB/ErAst3po8y9FZybteKQd2tiQE/" ..
    "KymIr/b1etGijjNcr98GTF4oQrlYLGSaXELxeKSWn+37g5IKnhob+l0vF3CJT/6j7EJtSC46tcxEOEyqYCPLhgQ7ziknUk+OxVY5ZFq8ys52cO3s/xrhRvSf" ..
    "DzrKF2Zi6fbI2PHVlLp4s9s7ZxD0fkqR08W4I3MMLJIeVQYFtMmefEarGpUIl6WuWi26Bs16N7ZE0JCcrO8dSHS5KXn7IMtq5vyBA5l7N5xK9QMZabwp5ZZS" ..
    "2W+5SLE9/Mw7BY1FTMjeHNpcdGC069AcT3bBjdgnTmOepfgdnJXwIFztOzHAynlaRfz/NDXgSCHSYIZvP/8Lrh+CpL5tJfsP8kXF66BfF/WIz/3itHWRaydO" ..
    "kPsSMdt1o0VolRI7xIT/eGV7bKAbFx2dbQWstfM9nc4p76JOIcmLSrOLM1zD3b8ieqo2AuR+DsXCs+cvhWzTOpYEkG6GhtqcVG//wW6lNkbWQU4HmWVPg6AH" ..
    "foSsKNGDQUaBqJZx8q07iitvm/R29KkjRj+9CEsOdAG3/trd8eKuvq1NyfsJM4S1PvIyc3CJ4WTIQE+5dXsOIQwd62EGgI1ZwXtX7wZSY2UbmoDA0Kwy2jf9" ..
    "e2gEU/siZk+5f4A92zI/b/Ewt8RQ1HATa8xC5iJETQmbpGNulubKUBgoPK1139Gud2T9T4sZSrxtfu1OrV5usaaI5wJVUW8NXv0wkhI9BT4vb9nBn+zI7f/k" ..
    "JmLCO83oRP18ysUrje2CFJrRA9afWSCqF9rIZGgyXzvcO+zKZVXxioerexgt2371hKoPAR165Z1AOIqaYYI9DSpiuq0w8qP+a5o4L8AmeGgLf4ZyswFNV4C7" ..
    "L48JkjDOYmMO7NqWnuuwyWRryETO9RsbXP3VdeyohqM/0l5eqyz9//ytsMv11/cLxdDcU8t0EPtt2R5Ylp6JmEVXD5PO8L2kR+57iJUy5ZeKlOQUWFh5JCKb" ..
    "1u1GG3KVqomhtW3WIws4nGZVEoZ3VnbROkzQFAb4eqUGny4+L1ClwuARWDSA4u7jK3qaP3COVRnzlUof04nO37/oR5C56VIbx+fouSgMMt9+OU7XVU08A2KH" ..
    "jod0VlR9NTbAQZ4nGGiGce1Q6lsEzIyqshChpXlShL7QhdVdAwscTfap+h9fmKAsQ8/lGcrCkH69ORGdFt0W998crzuFXii82/ZRhA2mHCtnTAJ6HaW8/tLK" ..
    "umBGq6yuw/3g5oEfNi1sfyUDFlO+BV9dPr7ontk4T00UMdDznh5/Q8kJBCNQbl3NlJSjYsUQh2/45rJh5+T15DzLDv83/wa14ed+o3HAI/+XoCEw5ZV+YSjP" ..
    "qkj9k4xVuajgqMEjpsNAlnebZQES5xXAgxgTcr9TTx1BnIuXjQX4j8X/zDIYwgLZp/NX8pY9FpCyOMZHKSo7x7ktcjhgMj1c6h8EeThoVTMZt0Rsn0Wm2tCs" ..
    "iwAXtVAocGztBMuLE3O1Wewc2xc6QpPL9HEjvW+ye/pM2qGveiu5hZmbsM07VzAoiaw0AKYcA7OliU+SiZ9q2De39C0lnZFOvC+V2gLFgLuz6tACW6+rMjoR" ..
    "cpYUadH6+BBvnZG5EMDCXlAsDuIk4FFYqkv5n3kAH5zMwehmwllQrQoO+59Hp6U5SZK6v7gEs5ru8vScxD5eMK0KjQxzwhhD3IcwwR/sejV3yQVOyYyqUh1t" ..
    "yt4P6EN4d+bmPxhThYKwcmGhJypj/qh7qNiDDBz0E3kDQfSFFYOVjK3GL31RCRJrkNKue4hRBAD534098+SiUMsVkRyIeYNVJXERvx+/Lzw30YTy/pxpxjPi" ..
    "A43+mV+X4LI+5uvndWKc3aaxg4Gmwm4xhhXy9kn+zxZKuE3W5Zcw2XBnAJxljyu5RvU9t+iU8cQg3kbDpOjt6nGhlhqnFkCihU3JApCf+h5ope/IRK6V4opG" ..
    "VOeZ+YgcQSDjvh+jtSRDSxQtWl+HB7WMMPNJW4HJt2cjMtrr+eTfYo3aOeuIMMQSbrxoZ2GVXBkgTb8v5YlBi4ua2WBbZhcvVK1Zc5VWdrQG81W2krSnhyPz" ..
    "IiKb8A3S0Rljh3qwGzEeAF35Lc4xxhVq9XZA2gtCIngJgBVYrmh4hEUvgeRG6A5YdkE//zwjk7g3abA3KiQR1kuKJk2JyKgIdZeMFVuAc3eCl53PuQrYgOMy" ..
    "WXG2CBRrNPNpvaPRFakLUopEsslmJaqsdpS2lfs8TU3jreQVXAAj80sa7Lvoq/X/YfddG57ebL4Azeokfofm3Hkg+wQNPVaSuYSiDbdoTx/sragHicPzBm+f" ..
    "lwRTwhV14avNO6fN62vCsJlqqFqJ68iTykMsYWbGOXpMRNhu7v7YKqqMQw6qtRv+ETIAz2Aa6jcE1uYi3eU55dHysYQtHLIqM02fXd5G9yw0UQttFTJv8MrH" ..
    "3cak+i3gOWSIyVjcNCGL+hlsal3pjaz/rylaAgZ0GYZfONx/nOYQ28VhFvyn3zqBhAQmJ74ceQ9vLxmOJRrdDaiNh1UIiem6Lhb2Tf/UFZQFsADd4v+7Q//s" ..
    "nE4Pd60Fsjs4vAVQOdbw/jP0aygFJ7Y0gsZLY91jt/Aumx6qirYYRChESuDtMrKajUzJ5L2hBS1sVotHGZZyS3DoPOi5vu8rXiQIQfCdYh+sUaCzF1YLGrRJ" ..
    "+lJe2kpM3qPItr4bUoUDYeRYNTqrnZ3Va1CivvHusBC+3xSivviWznx3uwOEg7gf0s4KcpsijPajTEIfrBNmzLPHHBatThamWIXJxiWbqV3QQ23GY+WM+iCS" ..
    "e2flGqo9gyn8fLyOk2/bB3v8EZuH6xmxKkKN6e4mqJ9WKOHKOx3OJce7QCfzWf8pWLURhPG+myEOOL5YIsmeM51cBZSxb/ul0WnD4Ue6kjp8XKunsIfbNoS4" ..
    "gRN9rLWIyyoPhpPEoHWMy3EZwV/QCxXtN8RXmBmQyUMTFDXARzPybW7CZTK/lNVR46cuYRAvhyksosJCn7xOz242OjNmCpJKlLdt9Ut0Q4oKoqQiqVp3stwO" ..
    "zM6cJ1xOd7tHy77Y5+4pzSt1qDIQw5d/vpnS2IAHT+Vk4cLhri1Auk2f4gi7aWxEGU2etoT7oVcEyNrP+Ubl7UqaWF4DUP3fb1m/8E9/Sd3qxczxgleq0Tty" ..
    "ey1dtxWMGvMM7RZBRMoORK5LFgCZ2ajoovOVlUeq1myOjhOa71HggT9TKMddVy3FRvSruskVR1qdv3Powjz5gh5ZFk+LdMVqHFl5uMkwHU27zj6vvkyQiF4J" ..
    "jLbd7A85F/5GV1zTe35Fn8dcymv+Tj96ubxf1XNJzTNniVRPNLs9MU24oWvLov3VR6y8oR74QXkb4LUCl41kmbk/xUs9oGp9JXJ2lSGU/VpiGXn7iqI3d3zn" ..
    "JsxSyfsq3u4raqQ7MXrgmJ5CfxkbbUsZWlcxfcknE70KWy0tad0flG2yJ5dlSaPaaWeZlBJEXnWl+/+eWjqv8CYlw2fdePQqtQW23FWUeehVPkHySFmyi287" ..
    "i3HmhuvsIgRFFZLc98FFf8f9pr9kgiXl0OJfjbj/lI/IIXRs22vqDY6op86UyLYoSWpAFeeRuvvOd9f4nC4GD/QUdBep+XNg38RYVsBtM4U07lSNRZdrjgRR" ..
    "mi5ptBcv1heyCKlDkxSOV55Ly0pVkKTfDS/DClKWXPchETjFIwHSQb027SXoSCZ+JCKDEFTgyorpQFJJlA8AyLdWTF+TmAGiMzpEzvGEFb1WX0JU31SgrNry" ..
    "Iq4QbQJi03dAae+MsaMBLfKvRfqgz1q15o/waFYawOOvBD7bFM7/qzYLTrtFtrl4Sf3IVEdvMD4B+bcAvaU1m7y1eWsricYJdn+tLGLvEgHEhB55eiGsPlYy" ..
    "Rn9TDupHb/S+kwJ/jLoJ8KhkZkMIGVCoewYOH3yFX4bikjH9PAC+3OtZZhEm2guHLfdu0DRhNPLhK8vow5XHUMmhd/AxwxljOFNXckHCO2wT1U+/lAygnHNV" ..
    "MW7xjkEXIyT/VeWWffDEMjMABz60MO9Y3xJIpw5c6iv4lN2y4TnfP0j3U3dd8ZrK3O3n+L7AoytYEK4nL6nBSLq3F06RxmVnt7Ap3q5++I3doQaHsJi7LSzs" ..
    "wnuGwvbfoJAksttZ/yjbJakzpKsY826D3DB7RNnmgci6vQOg0jWXaVJE6/tqMOa4jDz5whRXkOkmv+bNFsYAkdE66zWpvqfGyTCl3UH1chsjNXzoWdFi2GYP" ..
    "sbQLY49akEbPQt4QtQ7ENuLVlP+oIsntE2m+bhwontqnhEHqEQigOqppyVc3JoEssWTo7xeKbb5xpdWmfpjjc/EXU7maf/7xFjR6ZJoDoS0Tiz7XjQskv6jQ" ..
    "wEELQXvtRhX0MPs3o1Insuy7jzgFFXq21dy10VHn2lJIEWOR+NpkQNCh1rfd/NOnn/9SvzGHUHW7TG4u07wXaMyku8MA+wwWmOrTo46snnkZHp7tugsnQp5w" ..
    "wX6vfsecarv3YEqBmVergjDfpK1WteTfoN0fgnCstLPA5MoA9F1IFqlrGjAS3yr0fFWtOH9cqDRFUFwiqDeAOEP6uwrpPWoB3zrxalfuypKrmx55mM62bBHg" ..
    "s+2hH+utNRRs3bFnZNJC/AZH6WFvrl5AEqIIrKReyU/oZM9YYIwmvHdkeJjByfumNmETPyZGc4cOeVT4LXYOlxNOUj7LIa6ckFk5t8e4X69L681mZ4RxRtqI" ..
    "Lt18h1N3HVDLUtlfHDeW0MVbdCLz2tdu9NiELcyYm0WT3UfUBL71mwc+FmNwaAoxH4njdSMRSs2L1joZL4m6QRs6wyiDU1BPMHk467dQA5/qTCiqBS4i8y/3" ..
    "mMnzDG/iLLYkNDT+UqDULc++JNVNx3yKJ+Z0HIVISW/YPDvbUvRNoGRX0FC5pPpBC1/QF0incAs599JIFMDsj2fNoKMiL1vlWncR8QnKA5ZGttH3Ke0Ms9DQ" ..
    "ALMWQHY39I+6ix8F9iSF4GuZhNBUBWebGePY/kK5waJBSpDF+VUp1IUHOn0IYZsiY5yVN+Kt4EMgyWmHlAx8yoAcke0HcnBQzbVKOiyN2eC716sdlDgBxkDf" ..
    "DhniEGyigeKt9Xt2lA+rjNnQOJI7v81gnrVs4MRPMVVobbIYRa3/0z9Un74hQRUZdGE1wvopSADxrW1lirpx58h1V8GbIPf7S6NsSzh2n34iTkx6FKo3tI3s" ..
    "MH5bslJ++2W/sDj3K43XbgbVZrPjOFg4K1Ax0/zr7XZWvuqwGZKaLNrpEu2GCpdXZ+A4Ur1IkSYZ7nZsxH8cLetyzCxC51w2d1tKesl9OFYCwjMU9suddl4v" ..
    "d9+pN43MmQnQZR+yZfRME3/SSe4MVdLFPxqWSeAatGmcQHkEvMKdhBLzySF3hRII9FO2aJK6Woa0PhqvPWbJgy02DWQkkKSUB92GLWgt04WVQEqH8g+D3+ih" ..
    "4nF+skk0mQdyiM/nZxBuL7VRUbsOMKIKsnMLPlqD9OQfp3k6AKQD778X+YPZ0GQtq6s7dcMG6qh41JKx+NF3/JSuRMIUvYW8RwARzHfagniDo3/Mhn/Zmta/" ..
    "JsS9YyY/GORWEFLc82d6+ZQuSbFJKBnugOtxNKkLCt1ooSIPmliJEAxWzq6ma10hAkKYda8K0gRtItVixop33z9ei2gugFuMES9crtoeU8T8t8h08FYj2pnC" ..
    "SWyXDoi+mfcyK+1fqNw71f8v8H/FP2Byhtb/56GD/8V89zWuMBo3q0tH19Uf5lDZTClI1LOEcPRqi5olnbkzhwKfFu9dcUqN9hSLXVJMU0/24T7ImFT+dNOE" ..
    "bQ1Xs0F0a3Eqc+/6gfWzxrK8T0at74kCa0Q8kEIMTifYkGGX9mNAiwkir2gDu7b4S9fGr2Pp7zYeoHZd6lZh9G2I/cSlhMUI0Ifj9clgrDNyJzx9JD8sNJkf" ..
    "wRWYEsMzCzDH1uCnjozjVF8bm7Ze+/PcvG3yDv5D0PVjigevmM7DM/jrkRCXZfTybJp9o9g11v5uBbYWLfcSJ3rjZw1BQw4dyUBU4bCkyP2G+L2/c2sLEymG" ..
    "fnkeOHjvjBCCgRV6rE9QzHIFafzk8RWzky/8hcenSr+MdZs/m+9Lj/VVxBez0uM9PvixoXzxgyHBzJy1laF+qdHw9N2MFMm3364N7L0/p7UxN35GDefJ+zIo" ..
    "fSxIkgxmCKBtizs/DRr6L/3QkHt8JvIeazr3RKUP5GuhfvMgS6d5wcTgmSirx9f6VSXsWtQzzfokDO7Gev/x7A0k7B1MrOfgqn5I7kQUtymq12mfSrdfisxc" ..
    "SrrW6rmLWz4rmsmmHsogO3unqnvVKSFtFxBz87uIQh1aQfJuavkgFm3rBsHTB6+CdUL6OMlWtpyuZHvkGpRNF/3Nxw1iA4vlNNt0RgIPlRr5RLDzodFrszNx" ..
    "I2ix7H57NOP4gWI8qEks/HP19yvtOsQgiZKH8rrfFzcLDCY7sj/og8hI9KPyKg8MH//PDTwXoijhkU2cBwTzehyATy5PybDcEj8zK7JG5wWSh3A4q8PjdElU" ..
    "naq3yfOqZT5hNxK52CzJyS6GM8UYCNZykvTle/gECVH4B9Xm4oXL9uJMkYzk7MsphdGDPas9vEq7UJ7dcgfN79OqNuhjVw8JqPFiJpBzTcESoQlHbmNruiNm" ..
    "xPlzX6Wl9HuO3g4GaYZmJYIse1gKl2k1CAHIr8Aw/GY9enJbH4V1gjGCXNHfQN74Rcpq2D9v2v0FybQDQb0WqVa1mIoMpdGBWRqvvlly0e/3NV/8SV5+YZqW" ..
    "GDDb65ZQVMSEmosa/wPv6JNncUyWqpyP//sMaNeTL8nJgnv5PrbEXjmvThjRrRior4sEDdrkZ0uP9VKavNsmUexs7e+6tEJsSe1Fh1hRWX3DbKyisSBU76nc" ..
    "qC5LY3pe9tE9G4z3YVswA4U09pEnJEQPoHfvc9Pb/CUQ9K9mI1d1QkjH1AH6/3QC7u69eYuORdx8YWBv28Y9deid9ozKC59WU8030q2qe7R7Ps94rZVIHckq" ..
    "Y4I92uytGaPzmOmSWihPTcjJDLkA43YOf+Ej///sgX+ZD/rsIKawxz1z/0ucmCO+U2tNn9c+hIVizSh2ubhz/hDokKXEVMeEUjGWkDTq6QFh5CVXIvSuDYyP" ..
    "sJOWo+2NlJOo6WF5/ffb756fYq4APvLZxnbblJWgArAMRf4JdWM71DzTfrP5G2FJViQ4CvLMtGl9x91ZP8tGWDLUdLYXDvWbU1DQHstflpTM7hcHpIwCQW8G" ..
    "5mz6KmV6dRwzLtFRrGrfyWlali05SF7P3wmjm7xaezZCcqaNAFzNvXpdxJoUtc+kv1PgEU0voFQYL2sEFodVRAj7vwVaLs6VlCImAtfc1iMzfcX8WK19zqgW" ..
    "ZkwvlbMTasZczLT9KajTt6qI5qdOXei7rc2JP/og0naFwp/+7NZLYSSnVhA9Q8DnTxAbqYHWm+SQNlboJLx23I2Coxm/lJ84wOW5igPT7JPChsAepQFGGRqa" ..
    "w9kJgvlxwtkuubSwEfOX/u/rqii8uJdwegwT2Ll/2DFq6rH5n9G4I9pQaGZozUFRIO7sFdGwmzs1kMSoz2k4UHcpfz8FZpRw/KPCma/smf4HUoGUxoxIsjFh" ..
    "Qssalxko+iTRaw8NPj0eMTvtA/vPYIlkFXbkQpwd/SQud24g5vgAq8jjWaePE/SmEbSSBTI414JDDuA+rZqDleUTs8bbvwz1VOssvG2yz3P05Nqy01/twP1D" ..
    "enw4/5zNhqKIasfPpFxfYcSpNW8FHmkOYKhBk98DR/PBnZTwksZq9T9B+Vz/e39F8m8uJTHRMbJB5f9UBuUkU3xv4sazqWr8SOCw3+8B3mFVWNlsU9i4xeo+" ..
    "KgoQkJxVZzdga11ce5SIIgTQdaQoDj6ZfLpD4NBCUfXJQG4RYLcNwn1wu/dhkvjP0u+/vJ+VucfeIaGIdtx6Qsoh3qbxjwTP/L5gxVibrDffNAKPsM/NHZ9q" ..
    "6gBXXU16NdwL5OzkZV9R7mOodvzsrQ5HwyM89coyBQN7B3pmRVuFk4OAQuhjKkvvv+siBYH4nxP0vTg4I9P2RMNUG/sdibi5bz7rz8uunbiyRSg6ukLWHV4a" ..
    "AEm52ec6zt5kRvEn+W998G5rsi08qUGOe5hvWu24z9IW/DWA/PrfhVSAz9Vxrx1hysuEMI7vfFqUTK3HBAvo+2ONL1VZb9++EZh+6M420KB1UFWJKa0oNyk4" ..
    "orTV3nqyxkTjcZRhxaSkOIwN71Xcn2pDqY8nixhKgI0Q/bDD2wn9X70blEpPjkkBTNjdGdGVpIoAWiauZ9BiOuVaMXwsYWapputrtxzYmQ2UdFmC2UBIlt+U" ..
    "o6dl1pdkZ6DuIU85Psam88Q4hVrmufyWtbUiTUDFpsQVrNYgdWYQLnNzeEv9jmcwo18R+gVaf8V0Nqz7mZSfQD2G6/ThXvMahPFJmgGceLUdgqZZrBTp9Oiy" ..
    "i4uSyoFwqwSt0qt9cETzSqGYrEh1KCN78IkLLhGZ69KVV3X88ovYLh77SsyJt6UrTPTOcx0fjwIv1n3dI4E8W20P6Xr/2ITXSuUuwZyklASLvutT5j+eqrDF" ..
    "tAz01XsrO2ZNyLc46rhKtkIVi4UDLolX9y7BMguxAGy3NwXRDevMrKqipA+luya8c9HVzRr/MMfH0Cda5i/VfjAfVe4rcKLoO12iOGfX+uSyfOIcT7Akkzl6" ..
    "GbkfdHEG9eDSRP8BmqtUzdkhiFoTuLFj/tQLQ8wA4GI8M3/Lk/dUqSF71GBsOnv+mnMtQHxHPGvpdTz6OVX/68t5NtiXnhrkgdW4yj0sfSumy9N1PCUxjtuk" ..
    "m5IuFTd1vrtGXLIQMlzoJj72Ng5upnpPDqFniMfYX0nJoKv78dOwxgKVYH+h7w9SL3hLh+y76lZwfIAvRvS9vkKm0BVK7zVw16R9F5AZdTepYnOLyI0K0m6T" ..
    "hldtG2NZ2JNeTEbathb2ThOQq7+Sul+N+QB7XZRLlX30UIt2WCoPtkSObvUpSW6SqPnDwSLtmnrC41fVAC4Pq0wY33BjyJPVYGcnzU7D0x68EXKBUOFn5T/n" ..
    "rmNbkXw2S3RI1LCVmJmatli93+osGZNSA2cxDrrhIn0FJMHMoB19WZtOA/6PDtivBjps2UuubcxsYhi7j0no2IkD6Gst81/Ez3ZT2zw96ehiXl+c59SGh57k" ..
    "d2371kDjetUd49S6jllSkbyA+Ci5jN66OBAsU/5DeWA5viLpUWg7dwpVvIeTIdJT82qn3nv5d/27gDStIuhF3h477xPhY2S1b+oIpadAYpz1pxrnEup+zBYM" ..
    "OU6NIH6ByIIkq9ktVkw7IJLhTHBe56rtiu2NhaS22MX6kg+jFW8BoBrJClZjFj3oX0LLTvnfDQETCSsLpGqxRnGyyqXPnEoNCEQg2n5nLVZlgfq8XFKRI4jj" ..
    "iB8X6RvMT7ZpQvLxlUgSlvdCoEh3Y/JNif5UZfjGr4Owvd0xwibBG5d0uFE7wbFmj0ODpT7LtTusYdaz7JECrZVJweRVZurur0lIW8zEdk8qyB5E/ehszkZy" ..
    "TtUyeEyz1zqlnbStrLKb4/LdD0jd3xpZYQ+z/zzUqFeZoo14bIOHE/SANaPMexKa5F+anygs+fMrxvhvk5DeBp2Obpto78/GkrZU3r7A/PiL6pjpry08X/3T" ..
    "GLrqS3dJhUqixm3yRR6yb1dx9cFln+TCjBW+2QuDDI+VtBC8Uc6jL/rAi70zS1hghjlHcrJ/p9d/jz9i3OGMzqd7mI6Qoa+4fuARr+zvDKh1cBWnQago432i" ..
    "VBpHsOt+hSIUYj/8RSmIQ2ZKq6WZfIgRy8icz1SDXl3kamYIKeQauP9f/7ta4HzVt+XFHz6+O+4RqdYhft5RGjvoYfj4MG/5Ln3KG+f0hiPdxW0AW6P32Tx5" ..
    "Xq6sNW9KuBtNTFWdIR+Ppg5aHQ6QOfo+ghxawGsMLd2MVL8FkA6qOHcwPW7WBNq+HQs9nFvVxVXkGZm+RflPdZpNdheiUst3crrwrsoPeY2V2SZDHuEfCjMA" ..
    "RlOmCPFltTBhDuymkgQ6lzkaf+nT9x6Xe+Eob1mpN6U6BMOMOr2yGz4ROu+bTRvwMcDP3urU5gQTDrLse4NNNjOc8GALQqL195JAP11520b4SxN0h7uIZHIA" ..
    "mtKp1vTxUvTMWW0k+onkObhXsPCNOmmbqsXVUSngIqRe2uxU5jr53WsGvNeiiKTUW4NmkTWof8yEtHZtgDeCBrLx8AifqLcp4CafKgqGdz9QKXQhd2u4CJoX" ..
    "Jpj0+pV7lIpRroMcYb4RZQTzTbHjvkHBy20D0aKWjhy/2e56PTlGN3kxhBn6rixNLfVP/v8ZoYQJWkyMzYjkFwKRREe8e3DqpUc4S8HD4GEQooK+cs6z0zQ5" ..
    "kma0AaQUTD1EVU7LiSTXNPDHmOtBu3N7Kweeoa+/SCZxv45AJLazKb4NzvUmcvXErzXYUy/6WE6iTi0cE5CqZk42bNLBE/tJItuoPelR1N4P3zlqu2hfdc40" ..
    "u73KRX8+B6dvZEQxLPQB6g63VsKQ2ZPnbZbvykwWjoAcpEB9eLU1/s3w5LubO18k9gVL/nLhNWr4tsAzLq/4s1T1/6gZ7Awvgl7H8/yRC4wE710W+WUWTuIH" ..
    "qNVxeQlki42gpcJgqM+PJTWjk7XTyZr5MTEU7hvL2ZPQhsBHTOZ/5XQVHcx+s0dLAYqPfnS48An+U0Uz+FFbCnGaf9PFpzH8J5bHu6j648fCUdUs5evrlPBl" ..
    "WaUbdGP+PfqKVMfeQ2WhUMsp8LiIs0dr1PMdv6CxRvAfBo7Yv7KJr/RnQSuTpLKzt7kkhu0QBGS+85OnctIaRF6GHcfwSdxWcJVyXjHvhrLK1IDqTOAxgLdG" ..
    "YJYvzhiSk7ibklievf5hGnfJXKlwXp0q16z9wvLN4+2eaOxpJaBdssV5IUm5jHYKYiqVxJaObM+Oxu1k5jK7nVMfnIQmqGKykDukMMABy9Ua93GNfBromVq+" ..
    "nBkJ4eqcBbXvZHaNmjieRRv5selPy9tEqSMRwBo7Btr73gqEkUl6EgwyzE7dl68f8+4ADbwEIjmoRSaZDrmFsH8fYJDT7Fsr1JnAGgJoRsf16gVB0SeZpUmx" ..
    "zzqW05juDf2p2Vuzzn/1wOSiQ9BEm8RR2AbdWE2pWtXMG5w/K/04k+Vsgy2R8d1UnNMxKYcfSBh//8Qh59Dd22HIn7kMjVwAZF59PBMQrXU4FuOra2SoJZcJ" ..
    "BuHOq/NKIpRW5SQrrQsGh2jvtx7xtKff4lD9iwEKY9nycH2XRUOvY9DCR/CKIVOttZPjxBU/Jl8qRzBNd7bfJf4J/jTD5o9UXDwdGu0UbVjlOZ2duFwXaDol" ..
    "f2rWwmeFnBVL4u//DHZf0fxge2/SRfADXZndE2MCf21DA38z0q0+CPjCuLTvzXRqzhB/nFx8cOIcNKDAPfir0b1XeEe2q8Oxp/rTUZO/xYJcH4vqua+mDmfx" ..
    "OKM7vJQ/jejbInWVzY6b+cvwaORlL43BMfcxlva3Ws9+6UCaFJ0Fjmhvkv/67W5oSe44hfJxK9b1S2qAGk/2CjvVyWrPNBaP90wC1asv1bUqa+rOSn+A7ZZl" ..
    "Pqlwa+bIuFAwX9vzTbGiu5B4lv0g2S24yQgZi5B89E8RbNKV98d0n+vHFV7ImjzHwFNokSAxxO0XdF815N9aoFIcf0KVzzxiR/rJvp9v2PMpyG+ulPUYbNa4" ..
    "Q7EnMdAcz93JepJuMpcylcgeUsjuRmggWTeTUG+El/pd4fr/Xp5ahk2YwVZZgmC7ZNzydVRhwam2AOU6vodgPzk442ParVlCsk8CvjUsb72mUdgsLFhl15Kw" ..
    "A616kIf/4pLOnxB5Dqz8z4Bjfc6m//ui1/u1Jth16HFQaEv6M+Ea/9Pi7yXwknK4da7wX0Bc39ck47Y+ZpgClqV9DUszh5Cd///hZU6hpTve/np3tg5U7pJQ" ..
    "hypyHLix3BRSHvzWugKVcutCymhfL07aq1pwao9GE4O0INCTgr4md2DNN31Rx5N9qM7ny0LeQId9/q/onupnd9b+UGLRLWzB7levWVj9/sePfwvxpt2KCcAR" ..
    "jcrAbR8tSy576h4v7bLyoEO+nLHHu9QOZThuJhYvifZOs1bltYRzPldiUzfkfbbfSu/Tsdh48Injcjyf/Q/Hv+kOUVkgo8z2RmS55OAZCK/eSRlI7U6jmWXX" ..
    "dTKF61OeUZD/+/xFQy/5skqb5J3bzUcaEIvRJWXaP2aiOaXIcTJZYxyqhQSvgFyCYOrjNHCI4F4Te1zXp8Vs8X3gH2FDerjE3Nn93/9aPfZaajz6oXC/6Lr+" ..
    "0sozNdW3IAU5t5//9XR5Kylq+DYISGWjGyPVTnRm4Jv9Lwv1OpxEW3omnLfAnMTAq9bzudv40zIzw7OBYQXE+6XbQMMUn4xhC/h8/Khhd/vXHf9oJTmBLxxm" ..
    "t8Y6h9SOWHvmS0t4cGVjxKNNIXDpc9Cg+zpuMhMpiyx7drtFzu7Cno01HUxx2bHEgxuwxf/8Zcngo9u2hp8t4HcqFMJD2LnorWtT7Prgq/WSCutbFIsQaakV" ..
    "rLLG2Y2W6nSsZ7WrBy7/oCIRu1kEYsrI18ayft5tRG/cbPh31O8an69S/bCFWkRrzz6jO4cow4N1m/kisqZwOUxucvEYls71xH/MLf/4HkZkp5ywDuKFWtQq" ..
    "BpY/veC9cmRdvUR+UJ//I6WG8R+QPAr+067yVou1Gn+Ob2g3SvE241DJU1lUqyyxZE0O9b7WzfZ/pFp5SynNMa3N7L/CxoVpBZZYhePAmDlNwHdKJgR99gqz" ..
    "9PlonNqMA02rb3Hep1CfeHsZQ9iX3JXiHZWw4lRLiivXo3Mks55Yzu2ChygPknmxDzki2JJge9QkPXBQJA7QK4MqVRldirTnrwQb0TyYW0vReDB1/mr8Nr3U" ..
    "eC70D7Obipjk3W2EAmvG64rzvei//+oA1BcM16LndoHMDnm5i/9Qb6yS3gNVjA9DC6lWIABtIxoVD48WL4nj8oQoqv1SREx/75CS//9zbIbYgHT/bpj0ZVzi" ..
    "rMDl/BQ3WsBeDku2LX1et/QZrkbnm+3K0voKr/qO2Gjcqwsa/L260P0nrmEIx7l8cdrro1jjHxDzecMrjtn8cv8TT14cKd/DAy1tcN9fer5x+RZTSjvJKSGZ" ..
    "9JaH+GsKyOOC26/xHUQhbQS9mcrmPeBL6oWEBkPWqIs3ZsQa4XWfaQrqdin+TxQsXwDkFQTWzgBb8axbqBo9dJ3aHHyXXQ1JCpsdweeZrmUYClEuL09/d1uN" ..
    "BHcJahJanoPmi4dL+D2uZ/6EuqY/Dy+4tHaP/tIBdKJu+dINl6Ghke2zb+OaDHStwfyj5926HhR9/QXijq/FX1RiSvkg6GHkj3eVzGPmJvR0TrcYlJpzP5Mz" ..
    "xv2VAhc+QHLOCcD7gsfs9kV0qDY+tzwYjx5BIwd96X75Z+iGl/YgWuciHlPK+GUExEZERCN0bPtpJvM/Ga+Xz6lZ9V99m68tzZUtVayp528XDK/s5/zds4nm" ..
    "FhUeFFYbZ8ATmtU6z4wp53WwFvG+1qIO46/154h9DB1yYKaZdIwk7EEniOcZ+j8AxRvAP7FRgHRwE/22b+XNZHDzG8EYhY7WG+sBUUdJr4ywR2Vi5V5gKsN5" ..
    "1Nkhxff22qI+7mXbP4/fF+IGP/d1UfPnfFEosXvF9g5Fkx2ymCsknLEeNJMsjtRJFJhixKeKZ6SgqpyuUCx2X58//4BhPLnxdeel6v/xSQh/Y6zcneXiTRAd" ..
    "cpmfXYGwkyOTivXAzFMKOHosOeq4kPd93fryl4qP9nFe2USCooDfFDihX+5CwGdjofL60ZUo4IAVJYZ+diY16pkthdjk4Hk5HUyvzccxCXIhaWMytnk7avL9" ..
    "jjQZwVLMNZrv2pNyTHaohbkhrZfUCYvYGVvkghcgRKLgZi9w+BuHJmrn+91Pv9t5EA8FtdPFoYEBVBjdyC7uYhCCaF7p3Z5mRtBvoF9NNAyWXj4JoGiF0pTn" ..
    "l8yO3zM7f6hdGmiqX3xWetCzERGDVDkd88uOHHGcNAIHd2dT234MaCbobTYl0LiW+8xlFy0Ez0geN0sL17RW3WE5kiTaAU4A/woMpC6a4IFjFOoK0dTdY3a4" ..
    "uF7gPL2zm382iT8fTPzQ2GRlToa9I9fmJYmfgncSkxp40HRgdBtVutHdWcyx+HYn2ED2dkS6fS5c0OTwlqoWCeGbarW9fSsXf63Z9EKak8aTu4ELsuLK5cAy" ..
    "Mnr+0dgUtGgOApGu0Zzvx24vyokBQVVUrTv8Yawmb4cFduyqaZ52JA+KSCSkX7c+goGVxcdhXqj8KaJtopb/YvuYc+FNvmx9RRvX4WuX8DfcGvKiqPnUXi0e" ..
    "AyB1//Qiz2bAJLFH9fnT91JuyJC/EDDL3lB6/S3gsW1GXRyK5BDVb4KM6rGU9mPor7LXLNP5+JaH2S1tUJ8ozwp9yrPVn9GcIiPFiLhf24w6do+mohIPvWmc" ..
    "1AMypVvpw/oTaxukq33v++v7jFAViRCdIso+dKU49H2mduCedrpb0MhdgXe+HQghrlDINlep1LhgJyzMITFsAeN6VQeicJUf0gTvSNgwtuy6xma2SuJDNIhr" ..
    "Jf3fgsjAGXI7ii4xoqXkmM1jBxnFG/FdkgHK50BGL7VGfqsA5aF/v4jTziYUr2TYSXrio4q1dHDG1Hon05eVOkoKsqVBkTZ+oJ3xOJ4+bi0bSzFZHJAxplEI" ..
    "HgfQY5kCmSh5WV75fSxfbIGmVcOwziaNxFjspSpW1eCCj6YJY+AyRJW8IelYTOdPoZqPLiZhqD7aAaWO5zH/eILjfbMCXwVpcf8tpkx7ld3X8nCO7O2MejkQ" ..
    "WA0ukLv5cAgYCoKRvYscTbvrtTP1W9ZSL5+ylnQSAtFvxWpiq0GmWpqFfeCZKbnUd+D3bYuNtQugpO/WxPSdvgpQjTNXCP2baexKgmPMUPinR6efKXzkYFI7" ..
    "3dBGgla1aRKuElYxFx9iNPpsw1bzq34v9fVDmQsvc+s5IAWP4LCjCzAnGfiupF9pi+rc5579iRgp0cAm/qzYgD/81x4CZeaGJcnTxHiedpwXztATO0RtjcO0" ..
    "z+1bWKUuDgzszSa3/QU29zt8zKJSwFiifQsjT65KshN6r7N383inABDE2+KJIs71nwc0iMKdXk2P5N3MvKM3WcETLZ6IGHiqCIj18HH32mD74Z+qdaWP8B77" ..
    "w0OVAy/KC9IBCW/3KQvTkkFygHE4XP0gBLmosnzPWq7hyP8DZOK88ZyCD71W/keQf6wPagow2JD///xUMEhg+MX0RZ3Tf//HglbOqSFn02B/mm63V7NzvX+1" ..
    "oWEEZdU3AxxpFv5kWORqxUeVB34997GJE+rZ81KFK1PBWfrn3DRS4ZOS2lGVCOkZ12azscWCJH/6I5hyAz1fTyivXvxgHccJpgcPMFwrTP9NyX9zxqQMSxsG" ..
    "8IPEUUQb5VyElKUlA3IfFvC4LS9a25LbrnLjuuMj7axX2DYK5NgbaHZcgpbZFLOFec0T8o5mjlpLB+EQbDoBGyQ2F7ksNtK9f2KqE5WqUJ1Bd8eZdnY7ZP51" ..
    "FkiMst+Vg17Kf60n9rcDVeWdkJdszm4iOSbnDWK9AV8D74gRlvNyu1FUGfR09E+rJ1VPFZ3PY89IJrZ+0TwSzZ+SyleqAgBEHQOphuxqNd+Eg8jGKd5Q7+f3" ..
    "nwv0dXKHJIkHC9u8u3cKMS7rpUIrcicnIfjd1XDXAadPDUJIjnPF/i+vF1CSW9mwpD3tY/DvEPoFS904X+zfO6lB7HbN3tSfUT/RT00B+6pWNUhpCBfOucZR" ..
    "Cq6K0APPSKrxlOVGo8a0WN4xt4IjU7FPtcBK5pjQzAo/tW7ylmFDP5ueDOhJ4oSpCWcKvMs0r97qyMeLmzrQJdYnvDf6OzDfz/42AbJAoqGA3S6FYrjNZBLK" ..
    "22AAZ/Bcvjc1p/eKyl+6a8fXoiWbjIuuhHCK/85ifAM2C80h2nIYEJKOEJnZg1xVvlS0Jc7MT7PmcfF7wq1dPwRN/6l2Kn+nlqbfFRkKDvdVmyno7s9dH3bg" ..
    "5HGD9GH2dhF2LNUhObsg/7q6/AyoAj7Az4XZDmhLnMO8eB70mAzpzEwA2sNjweba5EO3mUIMgTkkqKCJ2vOMVUd7zsDKod5D+G/IwKEnT0zbEHe9zpVp2ZEm" ..
    "wU8gLogB/g/+pOIQI+tFXueH0ELpk5mRloDRuqCZvDRNTHLkUKk4absrmU8kTSy6vJRotU31osyriSDr9rJ9DV541gj8iYqPHjmsNw0Ace5joVo8d98IsYK8" ..
    "QQM0dkapkALqdv4RFZQtgyfQB1c3sK45EFR+fhKr37eu/aa18NAKWYCu687HtZb+F73IY5cGZX8JyVQF7FQXDxq2DW2ENkD7lj+W4O9A6+CF+LCu8kUYPKnG" ..
    "ffCqr6f4OvBKrZehk8a9wGqVKjGySShpUPaGVG2mdK1mvKO4rVUF3Oa/uWHJbjuutew9gGU7Wc7KU4fMtsN1E4UAeHwHJvGPvroAtpMttkYt5+5bQX3cVeof" ..
    "9uLeqFEDffzWr9ZDNTy5qRgpI9WEQcYd+PIgsLDv1/9F0zAx/if1AUNasVxkTjW45QaB5dbOGxvjfIVkchYxAaOVQx/6DHYbNtmsXvTLS61qJ8WSyfNmUstf" ..
    "x6Y8c4uPos5KPuKs+alG8fuTKC0I/UMgtut+gw//DWq8a4qBZvzZCcrkdtKG5fIKDJffscF1DnfCoNRVuzqKXcPmIoJulZzMeXiu+qgCz+1OxWyz7R0nWKb9" ..
    "adz/vMNJRFuoazNbbruGv+a9lbOM6usday9n5QNzANNpWxz7s8ElTbAf4/3ZZBROo6wjNMH99R275rlpK/P9Sx11tcOufy2ZGeJkT3tsw+4vg6YO9CYoC9ej" ..
    "3wsyKcLhky/ksn8qQTAL4Y4kTD7+ySaf8XmxqFJUDWGvAltlUENFTXqbjqu/4t3I+vNj/wwG0ls/KEV76I/Ha2jdNuoN/tR59tVgwe7GJ+sTJVXy+g77xjX9" ..
    "BCaIhIZEbafAV3LHGq5GVT7+TlUpC11EW/F8XZ8deth9zS2eBKCaY8caS5+pbGEwZLngaUiIOkfCsymhjcRi8IL0YmaCBTQfZF8eYKfEePZdn27qy/wJIoWv" ..
    "5tynsgcDV28075PxHN151pJnYBTCqVa3FrhwJslY0AOv8GVCRa4aG1yL68WFrxoVKbTJSXMsteAQoqo20+nza2Q3oyj5M/9tr7fqJjyIqHprruPePPKsLwp0" ..
    "XuLrzaOP/7u1bucTL1hwNQS+PQSzHCr/O/f96yYrcdCun9CT+D/K/WQwo/WqadXXqta65O/NWAC3wdK8QVjvvUGowq7k2b8Y8bRxVKL+nsdJzK4/FoTIEOgv" ..
    "FxZa1Gc+JDidGIhHybXK0h/7yVTZcu7miRdtukKU6DV6TwOmWlFtBIQDr563aQKKQq2EOuSFOIDt1pCIy7UnBsslFjz2lr0uvpyWaJNISTxUDGD1BD3MAOaw" ..
    "UY2Y6flcsy/iL03Eem20BOXaPfVuvuv+UBmSYNF0/zG3/+GK10z68f8hXpBwg+VENd6siXZCNEIV5jxzb9jlUaffuZhPUEvRDcRzZvfuWG5YkSYyPG7GUZxT" ..
    "3LCDb5ru4Hrf74QcGJQ9RUr6a0jRXP4+130q8ZGHmqsQ0a/K2vrguOfQmQ7hiTZbDT5RkQ6eTGwYqdztqKAMXY3C0r/7ahzWZX7uijNx+v6v/wdh35T/5fDM" ..
    "YtNLQj/AGVP6QWuECLk/vSn7QmjCSkXTImzSj0nfxRuHWPuCaEcCrZP0m3irK6oymzyjazx6RLHaUjK6b1b0ytQTk5JHOQMe15YoilGS7sd+oHeZfWiOTTqL" ..
    "S4RF+RRZKxGN+C2nvv//DfX7UHsnlewEsKaAWWPhXl3sUL2iETerYfx/z26opkWs2C5bvn1a34haIAXvYaI5ZxOTPtzEv70Nqi6mR8d6xHBY1aWnAD09M5Nt" ..
    "JY3VfO1UgAOhiibsQiES2f228Ne6hq3S440JQmicZc3JSejIYq4deBJPn9eSzz9QfjaY+3wVIx9megM75rKX2A29lbBSm8cKrWhGZoohugDNCyXDnDULcD7e" ..
    "yTuxYO3bRfeGcHPk2JuZxqdf/VoZCfkm0/D8Yny9svOautdacjPnQkP6BkF+yddQR6v6CY4NrYLdhuu1dSJfbo14/jOC01dHRoKTxSEy82PLBjAMPie6swtJ" ..
    "9v5ogn0YjhCZhFF0V4aXmSr1Ch+gn2GoHC5+iw0yIc5Hg9lcr6jgpIkHxkIc/9DSmsocMg2XJKExy58fXjLH398c/uIg4jaYPTMuSz5D7mOQbtfVfXa/xc1a" ..
    "sOiH61Xtz2EZbc3QXEMMdodP882mRN5k0bqb1GCiJdJrkgGc5RSeaZKLKKQHPqpooTw854MddM2p7Y//XbnyNG7Ta80e+8Rwe6A34+x6tLR54baku6WP07Rb" ..
    "D++sWaRzQEnnmWuJ0k1DHAPCWOxc5jOxYGHkQqJyL4DVF3RtEMl8X8TL2xeCC19xbaO8wRFSZVbFlOUhqgBOSptV9tafuE6qhQtlhc1XdkwgxiePmcDKkmRg" ..
    "E8AasinPJzV+i94Nt8Q1y+QhBXwu38rNhb/6HRFGnsgIfpyBremherDTlllb2LsZTBm8qm3noUhibpCwg5UA2cHmg94lLxGHuVQrpnQpMQELtcy8YizVdt51" ..
    "bZz4QGn4DFKQ1LD2XJpqgGrPNWabA4gdGAu2UR6qIiIzBNKuxH2QqlvPX/m4aBq+kxmBgwOPXQ83LM+OeIjZKBUShDtZFPmVjOnjWiU+iludNEKxJeK7jakw" ..
    "qKlHcx4mAwWFWFSI8y1ETbuV6+sTf/vNcMD1b/1nCAYMkVO0RpMG0fh3dDPSUyhPTUXAESLKEHKDczCLClycTbEg6NSpw2se+MAthNGjkHVvsMshDoHj3rFb" ..
    "uQELo45VNO1ih+s0Vbrdw1+p8cGR8Hz6b8leA9ARf1CjXaCKmLaHMK9JdaUS/Lb1y521MuNzddhXjXTC/hsgI75YxXPxn8G2MPAKATw0jMhCInCmduziPgP1" ..
    "cSm0wUo/PLx4SbIvgz9VeBBWfwEGPHLLfW2GTaPYZyvmDSeCnk5QEKJ+8xn4Io91JX9YrvJVb1w6z2r//3MowM4b3F1aKKoQUPfHpBQ+oJl50ktpDZj+nPYn" ..
    "FvnD3bJcbTcy4Luer+4kKglVfOnOgqYPxQep8yT72yJHzBG/bIY+Ow4z4hglttXPtPxBjyunGaJGFd8h2KwwNMAgBE+UQwp4OGC0rrfw2OvLmw4PQkfI2f33" ..
    "+qrrUHNF9TgNL/cXpM/VQuAWLqw6An9BBk3RvXDXDu+BIhkVCHCsrTpKon0UTXettBCMi1L1ZXWYlmZ578tq1y9rxfatY2xPNDgOj9UuU0hGmQK/pAPMO2GH" ..
    "wHNSdRYuZSI0aiTtd8ZybZNoE9asWzghhixYXu1MPT4MT0yeJ3AS4mWNZgeY/Y/Luqozv6hEbzSf9V/8nb/MPEidq9B/8CIUnkkS5kbaMkEok+gMEMuYrAcs" ..
    "LVJ12kBztQU+KVwyi483iPq9M4BklZJ4OYrEnhPpKlJQrXFGPYEwDjD68lDtaq+Vcn52OcUgdYMUZDA9HN12u51lf1KY/rN+iv9A9UZPFbdoFNXxe9tfIVJw" ..
    "Sn4c/CMH77ZT92IsBhb5saVOUIt1ypjAQuisQekYoV8oCpgRube7SJKpajn1C21nr02UGZQKo07C6sSBCqOddsjNwkqCh5TCr/DkZ1hpuVoJJtJ9LQ9v/+7m" ..
    "j9uLhFwmjBNZNZzL7yLlyfdyq82YMTEwbZy1EjRmk+gijBgQOxzsi91fTRtZlb0q/gwVsKwaxjgCcJfmIXzBQhFZWhzM4FrO2AR1XTMlMtxlDtW4OlbnyxeZ" ..
    "lO2ATleTpyB8BM4kzFs7rNM0aAp8IF+FiwJhca8hs30n7jVBFAzqQ/o3HKzqOX4KXm2fbycj+ifwVuVYWe1s7dfbC+itNMDs/MukT/HiFEBpUNyuWuKKlhVm" ..
    "e9KAQvHxwvE6Zw5/YpsEqmyXGJJBxz3YkPdJMirxp8oo8/Pn2PE2Xx7lvTO668zQ9u2wpQBDow0titlQtk/QbDTBn9W0gvouinMoVMbPwQccNHjibKRFmCxY" ..
    "QLDDaYvqcYF/1yNPKSP9Zub+Wsvz5rf/w/25g4mvIcp6RWcxpqwrqlrIu4YETU7F4F97qOlDeM+vEWdD0XWTaO88AXbixU0KL+10QJFsMi3I8GRGthGkOtIb" ..
    "Fys7fzRYTybWNVBs91Hd2+MZgWuFTX6zBkuq7aCwPYS/uyZgJ3dD2IN0ofLsi0HQehO9+hEv3ptn/12v+NoOPeavknT2Ng+qn/H5ldLkIplAjwkbEVD50weS" ..
    "ScRHc8YmyXozld27DwDqDbh5Sy1QJP0q4efQ/8a2SZa5MnSDEfHtDN1H5F7NffeF2MWaPepbwu3gvpCR7z5do2earMtLpEQRiQV0p8R6uOqVga8IBBiz0iKv" ..
    "tWXdS0b3XbzvwmpLAnhZD8jBvBdcujqR9ns8Vq/5rudrKMcoHH2zGfUVQu9ANHzZDkPSx5j0LMRP6K5VdjUGqm9PJls3HnuYnXB8PqP9a3LiLLF+pguHCshd" ..
    "55PsNV7AmXEaXLWdk9KudkRRrDesjOgku/RHq5Csf4h+BHHe4VRobvqnD/diwfBQowCyOziS5N2pWBSI5N5AdvO4YgL3J1BmUw2GsBOb8qSael/at5vI4Q0D" ..
    "a9BgI3bXSHI5pNoPdkKndk7pqxPLsTiDHvQkH/+tnoAk4Z1bonc5aFTG6H5LmYkN8nZqrAU23Hdf0GJUgcOwSfBhAGLJNJauT/R2DEM2QGLkkPvpJZTfDsiT" ..
    "Nt6tHy2DYDWKtHt+31ck8PvQOtne7qnS011dFbZlkGa9h8P6VNUZ9ydpHKAWQHv+cs08fn9adZALeMuToK2noPomvy9hA05EUw+3Pdfw46G6QXcCPuO5uorl" ..
    "96S6VBr/6kEGCB35TNGvlY6oa8GXjIHAMngMFaWGrX2QgXAvBKbMDquNjG2gd7ISWFzsyMrgcITUV/KakWLqWgS+v1HfmdDkJnicZMbE7jWUnUdIJMpXNiBU" ..
    "FPTPStTXPgNf8mPOBkeoXViF3CXCsmOTX9amN+sjcGoaVZObyiECW1CaYm/V75v0gMoyJGN8rb5/eSaYkD6okB9b9Nu+RAej2Fw5ubTFLpbXYYkk3H/AyeOy" ..
    "aRz9AW6bYD9cRaJ+ZYL0NAEXny9nvJgANKBNzEvkaxktfaHwJH7g/wpVxKJW5NmqxbEtWeYAN7qlvKodflEt8/bE0TxAYjGSBpa7dmJ07xUImyulfAVjQHy5" ..
    "meDblzc634uUpzGkln4noTXrsEndbCva/5TXiCorMS4hYV61FdEV81pj69NZWzZcqN66bXP+CHJH+d1zmj2yTn5SRFQP5ia+UnZ8QXBpimkn6md7t0fH6qp0" ..
    "1gn3vwvmX2DQhEdTd5uPlXnFf+IA24hTh38zBdQQGc59t02I1QmivXkDshwP/i080uZkVkHg84gpsoSMckkD4zleGnEfb4KQFe2aM/yVWLurZKOp+dypVqjs" ..
    "YbTxkR3afgOX0hdOHIVcFk0lqzEn7gPuS0/Of7JQ82udgs854BqgI+x+r7ZVeXpR3CdSYsLn4SlxqJx5Rysbsjd3tXQAQ6mgEaFIF6D9YB3HERxctpBfe/Ye" ..
    "UzZGvQ/CCGIZEv5Ve4QeBcE07JoxDI5D026ctLXTwNqYiNaZJIqN0wJHVKIsZYUw/jzZ2ty4wxFeVVkglqsTqUj7qT40xkEIV1zSq5ULAWfe8DrdmYErKHTX" ..
    "5uAlQN10PkIVFMXmjjA7277jX7NPMhyU85gHd1lUZ5wuYG5Dbyf18W/M9IoZgZDOb9Bay17D2HZsJ+ueN2qQ9WS61oUNAwMNPf2RdNH24KPoX+o+tzjDqaB2" ..
    "SvYIsXNysEHOzi2dDjaC0JhpDEeujn9T3tbTgPjMgPO1d0+DU22tAlvlcS4ifOAlQh0jHR/n7JtJtOnkokE3gJb4kf7NUlD6O7/+SP632fUxDyqPWOtd83r+" ..
    "WdageZttIi1uFDytakZUM0Ra1cfqdlae6xrPtDFGnx3/+gwqLlX8CPf9O122YFPt52V03/ovCqpqd898/RSUrcHTdaec8h9gLEc7SBlkzSlcXT/25eY4vqZ5" ..
    "GZsu2+3BjmLdm+OapsM94ADcsrXcinpzVDizvVS/qH7J2FvaZZjiTXbfmho1/43phLYm1vApbna63UL7QVrlzA9iOCmkqWW2s++1RqLEyjAPyk62P0C8Gw2u" ..
    "iyVeoL1xYoiZ5RsbbInwTqgwU73EXqqIK818FuG7E99ksRxD/0hQst+RJKcuKlwW3G4b996QWOUAE3Fxg0LsNt9T3EcX8fyDf+UyfGlc2YIZQVP7Ww0FnpJS" ..
    "VIYgR5Q0pDK2HJf2T9TKNs4ndJbz+aPEpgIDmHfxfRXhsef6AR4cnI6HGzMcopZ9/M4FbaF2XqzA2zxKdeDw2N4+ED/9jQOtrNme/+Vze19CDJRDYPieUNq2" ..
    "HPryS8wnJFdJYMNebxSmmjPX0DSWNGAdpSxtsiempsOlCRrcDsTpgQXVdAUWE1krlCBOjaBMzAlq5lM0yz7+pPT5YfssULE6ViUf9qxQRAAA/v5Hw+afbknv" ..
    "8F3ZUcyV+al76jBnLOlwhewzR9UEKFAL6iosOhdjLuJqIeA2PappcmjAcxhR2gAvzh7cnJ5GcUfsoxBNfTuILcAZkBiNf3XhQ924xG983vsHuuM+MObv73N3" ..
    "f7aQy44LueTwAPi6ZxoxdHKCO1ilyoQA/OY+mSOvHNerdUo2qrqi9uAFWm/Lf8gGgFydtoPxl1dBZg+9MSGhMkX2vavsY5rV0NDTjvlLS8A2rEwlTnDtxnF/" ..
    "Nh66xPRZ/+GpvUUzPYQzvZUOkxSH5c36SFraSot9Q9Pkp34FwZmT2kyz8GtwyrX3Wew4NUeiZg76ZQR1mw4yYPVsB6LqvsrH1VsXtqMKpQjDAlr0OWM6mI5M" ..
    "CLssZhZrgwQ3Mug82o7h86+8+FFyXihsrJvzD8UqBQEiGjNztdKYal/h2r/ecLt2TGAtpiaA3LrwRcFn7TD8cl2DCKRDeWxspCj7KhQtqeLGrDI+SIxhwaD5" ..
    "IGSDGLuxQV/OOlZmbZNsOH9KnuXCwEpuaHbozJ3s5bufPig7/ykTE3lPL6kyCf8P9bytj830FljqWN9AjZoHTfDdHsFaaSATa4QOv7K9MYcqzGZuliuji7p4" ..
    "Du6yDunJHEuwbE8keaOVJ0FS7P+9bNS4Rmqpji8hrS074PYQpFcW0vQdlvm4gb8R/VtzWEyM4GiShFnN17Y1Q5yTbqgO4mTycA4vI2INsJagnC9ekH4u36HI" ..
    "fSPv2KSM3FaaUn5PNYZbZWMzj6910tuDe8JV5oCkl/RXnjhtX8898CqS8o6T0lkZPEF4Yotd6Z8s6ctcsdxuQg5a8kuwsrLFO5TxitwGfPo+Pa8iz4MD2jbn" ..
    "Nfdvxa5HrsALjWnG0GdV+pjzc5ety5f3iOza3GHKxmrXTSNDPgk4EZxZ9lHr2et7fQnkjRgryvrQSIWfRM28Qeqy3cKuyqJ1xSLMqae32pqvlZIiOSL0vfPP" ..
    "9+rjFgO5W4giS/7tByERM65E+RVJkEq8DpVcDQQUpslL6EN/Gw8GkZ02SIiTK+QovFZp2rqEmAKqcVnzVu8sdZLwDw+HgfvCw9NtHc0Z46Z1fWm7NnMUDCSf" ..
    "WSMpbM17wwA+UlxKnntSpEWWjiNwUr/XVUEclhX2q5fXoMpNLyoLlDDiB8si+Clf1+1YNCXRUmaR9ekYN0NImiI9GtUkGqzQTrom6786894SYNhLCw8i+GCB" ..
    "0ssQpEF1KlJQbCJoRQb25mYJox/Q7X7jK/QgtLQ/OfzNgD4cNVUhO4dyEunjOsBPu8XTq8hXp3neT9ngiiHESJWkDwQI0iwJ2BZ+fv2u7slXv/6tPwbmFADV" ..
    "P/1qOr2Qln9TCbSWMfSyhauWJAvNgyin1WwaLhXtaFpC0cQKs91iAC3u0Bp6A85nega4vSrqb7VPfltlCyGs7hCx1YlR3buAeWgullxescbJf+A+YAWLHKmx" ..
    "GHAP3CPu+7AKjGKyhcfXeMCA57easrqtR3Ma40nOXJnLkCkOGmUOzxuKWm/7WOASSAUiYARLBmzlpVOtdUwgcGq4dvc4p4sPd6uCs+x9ke6S38pRnRdYLCmG" ..
    "p20dACaENz+NdANeyi1a18ZA5OB9+e7IuAHgFWlNT1bzVNzNOIuJuNha3piPcgYV7DaxOAswq6cAssXSdR9176QA4moDynkWYmSH1bmJUb6seym6qGoAEVIW" ..
    "wEYl9wvh02lkH7gJdHSgbF9ny9+W6nLGrgsiaVGzrVc7146fpYxe4PvVu1EJfuRHdVO/h/hbrZP2mPBbh5sS8epe7B6/rtC+n3C+GlG109PaW3DkOETe6u/L" ..
    "E383bE7rrePyvVCE1fdOekHcUCYMr4hTWAB51mgfeuse4sxQSQYLlWXadgwOkQlML1wQ9rwMhl8Yzg06a/ri2ibgXLjj6vP5/mAXY7by0JLNXtz03Qz6rPyl" ..
    "zKgIegfKTV9Nnl8BpI+TzPA9FLFAQsAHg7NTqp15uHPH9qwnPRbECJyDlYYSoNv6KIVf3kVFnTtWV3ricUIFdedaZbUaJEN+J7ywCoj3qXxJ0PPCjbfgxmMe" ..
    "0fwflS2vB4TpxO88xedL0MC5DYn961FnOzV7CVC7hhhe/qgKEYhajVXNeRK3gTAxsZ+cnAB+duYAM6wUf0dP7JrHrnrNIQkWuDnNbMC1SZwg3Cpla4KtKlkB" ..
    "5KbFw+C9CYpF0lRroJ9gOL7UNATu4k1LnJsmekC3h5//DBicvBNjOFPOqeX4Y7VXxuuBOMpKA/FRtvEXJnioNgwmVuNNax+CM8q2wNG0EwYxefWMD9kk3bJT" ..
    "rkJwYKVXmyxZGBWU8HoStl3TSjRDbOHKEBxE1unsnIOJedd5/UhcJJUQ9Y6Em9xdHvQI82l2HQCn38KOVORKQ6ZY0Z2rF4vh30hwH6UvFarOFkN76yVvnMTk" ..
    "sSzwpZtufY4HQPHu1PLvJeAsIKBtyZuhAmjJTtKJo06yYmEUQGdwlHvw6tO6+jPY4GBO0TiKl136ar30pqqygKjMMyfoJsiycDuyLCywSNZTtxRdD3cZUqBw" ..
    "AAvB7LcwVymEWrGaHsE9o2T2d4w09LyVZomsBB7s/k3j5JwtwN94vRjcG4PH7OtFoXvPPIKr3hrn+wJBfyYrdzy+i5cTVtbwpg9YceuvVf+F+Fyy2gcJ2xvk" ..
    "B86J2qpIxW/EwAALtwjdSNGfapal7vwi2M/u4GmrlVElzu7bGrFlqMilIYqkJEsoK8D9JXArhO9bN9S4xoBrtwjrNnzUSicMjWt+nhBYUfQvYxWqVXwJ88eS" ..
    "zCJ/KYgKABgu2Tszr5MlengyFK1IHk0J89Qdq91q58q7eJK6HBn5lelwaJgOEHIWKEvjGHCp4Q45cdP6rJawSm+I1auldAFBPJiG9uHaicFOWZFFHYpD0TPC" ..
    "hVaK0e376vWddtVp8cn+rL4SbYOsLlKDD5G/aUUgQwnoZjU1MLF73/SxJJWhedfUmt2DAgkCKMbC0IUQ789KNfOcXHIPgJ54g2WTnfUMQ2r/RWEgXe5nDRd8" ..
    "OCjgLME87pESm7LhgyqVSfWGamL+nZ9bKVK3wB0RROlsLGLKrS6BHW1gBDD+k8GPeHiRQNCtO16nxHQ6eGPQb9aG9Mq2a6q0vn3dmC2kUeqMDDdoLIN6Q2sQ" ..
    "iHZjYSJi6iqPUbZQqlB3X1KUb3aaeqrfSdXNDKyKvDLO17mGLaA/sWxFlxJeQX7KzVnFwmpvCGmDM5mqyExeq1VvB3yhzJ6WwDSG1cfOptVuJG3Kati4hAJg" ..
    "4xdPDbn5YEBMv3/YdrYaooE/NooyX+QQnFsxq1I+1Bcd5fwpshVdDE4WNgUCR9PLo3qouSeTVzeVJprQkggRFDqsl2mjUXN31Qql+nIP7LiNOMsTaVDT7ZBG" ..
    "eEctxAUwqitFgmYrx+zeN5PgeNpk5hK+5cNWJMsFu00BPQ24dFPulil0ZcZKPpEGsHtKIL6VSMz+4kstHwvcvMvK+03fYeLB9jtvdwVK2JWio10p27jLmNec" ..
    "FdyxnBjVrxsSUVA9tpNoAxk3tYt7GQybr/TdTALbxUB4anV+XyEJr0J2FAueE3Qt1ixeuFU4kZYSdBNTPPYVgK1jXtlMf2J5jfk12+zq6T8n0M7TOJnIzxqc" ..
    "SDb5CGL2ZSYIhNODr1n4cWHUyVFzwMZ7P8I4QSyyyBVRWGrjyBZAf3aQZulMPPLUEAR/g4eDGwOO19CsXcvdB+jebJHfWUtbVnYFJ8+iFgMc6NoCs8Vzf9iJ" ..
    "coKKlVpou7WjWXaPLesxN3upVaFyX6ZfSvbi/CU7qqLmNrKQb5sZ/WTrq64oVXiUulfvnXjIrXalOauzv6UbLI/zDfUWMsKWxMV2Ir6Xd6a9QxAm5Q5vFSXa" ..
    "D28K41eFJai43ClSYBok1T8SDQ//KF/CGfwprSSkQOog21S3CmsWTZdhCH6rLR7IghBcTljwnP4QvFqRpxLd3qpvQzPMZS8t2XgLmhphOXYNTHAAACHedzh9" ..
    "yEnHC52zk7E4GQGERqyWMmqkrjqre/RZ0iHtQt0Kk4ZiYcRSyGOblV+GLSv3aZkv0dWI22Ke86uPy+73hK9U6tfGIRHVj8PmlondPo1xnzIxze/r2Ul9F/aI" ..
    "aZCWhwMH/5knV/K9EZOouzdAHgvl6EdQB2F2oYcSrnbCilJRi0g2CVeD+t4Xdrn8aaSe/PXw/4IM8vo7QjORTXFm3IyUu4GjoegmClpytLdW1htW/cU+4AfA" ..
    "j4p1NLU7CERdTr+h0nB/eXdMlX0S9vY9/AXqnDPP/N19U8KCdIX6UrIpjB6B2CbNFIWiXHP4JFw2YQSOgyjz7KPt/WTLdgBOjVBxyR6xKbCstxPNTj2qyZE+" ..
    "A/hS4YGKgf6Q+vnOxY5D0i4SG8nGXhcBYeOhH1sBaFpLwVGFWizOpIlLcDz5t9MeZWC0OvgK8U+Ac1lvhOTsDeuvzEx7wkg3/AsdIBW6DdMQYiUDL8DYoYZQ" ..
    "SKfcEfMKQ2fVuHrbKfkGNlK3jFXNMXPKyRK6YQrdAlCLFk7AVPOW1hhnK90kOc6Tli4UsNa5s5Ac5ilt7bpZ8RzMFVAqSv6l172RCru0XYQ+WjZImdkyCjOl" ..
    "AlMAblPz79OIy/GSP5yTfrlRvAIwrFJdtvA6g3LfgV0YyLl1aDTnC1d3Byg2kRT/qEb3nR5lQmZnJAk9TiFDFmpGEgJSiwxjG9RF9yRVFdDL+55gPBkU4j6d" ..
    "dyzP72Vr/aol/icDCMcX+BVBXoXiUMyYSCJFjzkaPl+SjCYFS1R83ZhRlhWtdTXnYk+w/sN5upUTRoPwT5rgDhu5DBed48rxDM3HDo+w8nHCm31nrhk4PbZj" ..
    "gM+GFYLH792xb7PJBDjMJZZi0otF48sFV1HVYSfsvPwdQy8gFKcPSZzCuRVblPIzut3i18vD6nPcSl6y6InGpQpKKLJ6HfeeVpLtJ99gDb/7pCv+KblIMkW2" ..
    "wlMYWe/0/OEGVJjpc1lDfpszK1zt/VXIMZkLWDikZPCnBNacLgIpkFyPuejgC7X8JF9/cl8iV+1CeBFi/WrnqwEOqoxJvuq9y68+AtgUmYeM5G6yBvGhrwAm" ..
    "A7UZkg5Oo0pNMh4ccP/DUuJSx1u/dyUjwdmq5mLkcf9AHInT5UHk1bvIFmZBkojZRHZE3NKZZc7hi0QX1OkBVZBgkmd+YKBOHDJTkke6V+JdLVHXDM6Qa5xH" ..
    "NmFyIHXyGwilgrtkir55q2kAllvZtaZK/hqUpux1zV3l1fqYAAP0PTgOCu6u6nV5aViAXJ2uAnlTJivk7zmKlWULMeCexiattVcGfDDA1T1d+5hrwRJC/DuM" ..
    "cWM275aLpIkbQHhcWMGXInWdBtv+i68b6P1tKXP4790H2MH++kahSxcC6nFPMsj6VlbqrhYyyadACyiXvYrw7nPMNhU0cA7JrcreERlwejM6r65gyw6VS+aa" ..
    "3ZHzbkxjn9Z3cgr5VPyFWRLOlMzHvKn0UwskEBxcE3NupjRMKXlSWwx5pnqLfwlCI91bbrx8L9hA+IUWM0wiB3EptIXW/v3HLsnBdibY/6cq883dXwhAOXkU" ..
    "g3L23TNXQnG6jzErQG21E+/WcW3lTbiPSq9/P9wPMYEYRJ1Xku4kFEdljQPiPNWo3e7ert2XW0snNvAHJtumTBJGg24gpfsV3jLZ8g/0KKgNOITCbaNPRTIT" ..
    "Hs9WYzWtrr5L7Aw9I1cGI4ZBAcgD6LmY0ZnFKu7bR+IM422Kvnvfk0RNmIxE8q/1JFJqUCJt8wAePHNQO0csJcOKAzeTMyRyVqr7YyZ0jRnJUBGLLlWH0z+i" ..
    "xUCga4AAADedzplvgYgKfFn4tiWsAJNNyFb75JkFqVSTpa6+PKL8R7jmnmpz2IuBAiOyoB+08cwRX26JOM2pziqTaC3Wa9Tby13TroY+UKF7rc4QoBmexOLb" ..
    "b++tw+ycaBX2xNmwMcudS1KnADLDC5FGq97MopeY5jx2Bbj2cerLCoNK3A2WAYlqmaaHQxjqcKPagCSJdVM0xX7NauVrpF57TRZcv9in+OtojLPCKtXdlXmG" ..
    "gbcK8PcmSV4D1L75p9F6bHHdpK1Hbr4nCwUtNcLHcLKTW75Uxcn471sZRlNrOpZ7BefvYaKFUFoc+WAfGkt2Lxc4UIM7R29P47skV/F79VM4chcxzDR7UqKs" ..
    "hFvhEtrKgQlZnbkPrvrLLWxOgTsLKifXEmd8B+IQs3V487wxu1Fm36RxBLHrThZ/Bt1lSPXvDoD/Poler43919F2f3iYGbPXHshbVrsMlYKdF5piQMm4ZLE1" ..
    "wk9/6xO41l3HiklLMYM91wNEZZJQSJlvf7nFBQRJp2gSaYAIBtRw+3pSsP9XKojfpI9IOnx8NQgPRGwO2TAfAOmCA9wAoRASFnBVZKYYNxHrklTGeYRm2JvO" ..
    "YUntObdK7zw9Is6yvwhLDP0sAf0uJ32CbCd2gvdzqImKu14m4QiUBuKX1KsCY1sIE0BTwBZ23xCpfMpAHlpWTsFii59iCMh5+st05GcQRvo5+oT4VrZ5BIWq" ..
    "zo5/emoPLcEcFtwtZumEnG2pfusi6AnRnSj8RAU8Q97SPBA9AFknWIsZdsT9fDyHUry+JvZffLUyod5/4xTnC7VuHmHhmXXe6Da6jQwhLc1TFf5thyNu5D19" ..
    "rjqS2pxmxpma+J4ur48p5Fy7QXETjmBB1jWmx3TWgNwe1GE2dgV9PDw7/OeNr8P2aAy8Yoxe/4SNictPwFtjPcM4d/S1s7aPwS57ocfzbaDMZdYL98JqIHcx" ..
    "7HAsSA/NLjMLVu/8elMH95ahV9y/4BmGXNBvHB6/AuTCCo5jiaaHSZKcXv14BoV7IE3euPSkgMEmeCE+bioq1VVZtdXc7DW/3eZuryYM+Tq7TpjRZu09OUD7" ..
    "fS+lDcmwFm293RXzSmw4/E2V4+hKo8R/JZG/hXpR7BpK6eo3Hczn1W9ZGLbjMhOs6YFbFmVnZvqCIx1T/W0yFYAcUUDC7wUzVk5LH5iMUpxdzD0oe2HkYxm8" ..
    "TFww04QOZUm49ZVEBiSY9DxgLBWA/yjjjNeege40YpqxWPB/tw3l182p15GUNQJtPCdyPFSNhRvQHx3rYKVONS1LXWyTnsPJJT7FD2BR+gcPk0lHxDWGh0Y6" ..
    "zwcykaLl9xAcnra/s636xTdkM5qi5Q+QdldXTecaAlNqp8EBdzojK3lYWUOxphxGQZJCNtuJPwHmEIeXHQtBdKYsGrAE4n+FmXg5E4JSd1swT/riCW96iP0V" ..
    "zbu7IHRgtv3uPyHk2Q/QkUSmwcIf+iqTls3Jn4misy0TWvyrxyayPSjlYhUxiKhk8xRsRLhsViMR7PbPA7M2ZyjIsF44AAEhmL0Z3GMdqMDBqh3GH1n3N50p" ..
    "T72PdzEuuxSg/rkjSNH3kiuWHSfchKG4B3VJ+E9leKIHtM7mzPtt3JwphmZJ6MBAZl9uEVEseBh0E9NQ1K8yGsjRN/43BD9h6J1LaJh5wm0oeGvvzLXto7IN" ..
    "OzzRfX5nPWWHr6Nne1TlvyZXhd7q9mJ1q93cnWxjNFwnA2L9QKuh8IUhPdJNeM7eVSGOdAjwgS1Y7Ld8g18RvrRPU4lZSegybDKW5TCn70Lc94ZeMpLieOmx" ..
    "CIyfueewYRQ0CwDa5lRTTVtHI8UA8I1X43XxVO/ZgW7bqr1yCp6Ftzuw2uxe4c8D735Xac5M3g30EWY5VANM+GNdHc2HZDwCBup0Miqq7q4ew4lGO1anhmMA" ..
    "CNiqYT8Hw+7ixqGKyy2p19NNAfcyM94AIytuLmn9GpeXewLJXk1OYZe21/wZwFmLJSaV6he5Ytv957OzAYDLfYL2cqYu7af58MInrTYuVcQRavzPfimSX2cX" ..
    "04pHiFJeJQh1JS6iD2U3jmHOltXaNmqD5/Y0+WGtLxqL8bsh8lsolkUmtjrXM8AP4GHLVWbb9AGBfIFtTlrlO85D48LH5+3NBLTlRHxozLzoxJ9e3CFqVJFi" ..
    "dkUvcizdAByd3QjzEJNAqf42D9vNYBzuDdPWBcqOz7JeSkiTJDnscZzk5zA4atSbv2gbhecd4UsEgN9UkTegXRb5C89GJGur7qqDEV80UgLg2Tr3j0HHFiLx" ..
    "wgh+v7MD/r3S0yDWrDtf6zoCSwgj466cUkbYH/yby8FZn0tDL5Cy2jbwJgSnJ9lrbS6ZLxTN1q7I23bYCStvJEoqeTt9tlevs8bbiumcXmpszHi7MsbH0a4h" ..
    "hXBOGIkouHW4Q4Mdrr5lajERdOr4kNl8dZmBWU5uAbfPdpzvLkwtUopcRu8TW/1X96zeUC79kvqTQgrvUq3E71IwOszzlWSe5zRNzccPqSfDnCBvjNpE5PGD" ..
    "GltRhyVNdY35LpogrvKyW86diZwkkOsLnGxCbYKGDS8oREAkdBZvDn1yzXjUoDQzj/E6gue/RyghB5NX/YJzGR8I1JGZ8cvhusuXYPLaBLw1BB00EKa0bR5J" ..
    "POdRaVyPYKOXJlEPpSP9uCXxdJqnmztXDGKvroK/pJxh6O1s2ADYeEPZW9UvmdC3EsjyuDsf9cSSVsFwm1DOpBTLot755cvLmBP3gYqSc6acKXpZ/9CobcUW" ..
    "2tMYHhdiO3p6L4AUClTqSQDrD8KdfO4NpWz/gRAqtYJuEQ1yT5eBRQhIj8RgEUphPTs/6XlkHifWoJDyPvTmKVbiKCg2eYK3JMazvrGo4bYSiM8GwsZA6iYM" ..
    "0bUGhE9UvUbvIbUDI2yu4QDJEfIM5Mh3goMNcXN+kgSHB9Y3SqykSs5DaMBcAf01hhmFM797SdWLclVQBprTGHG6VDehhjbYfrVZ/DMtkdf3g/IoZlsPgRyd" ..
    "yRWLi+0P2Hfk8MZeYyV7y+2uaEAIQ7wQugFqS+bovyR0wnWrXu4552Jhcm8iq7X9+wCCHfH7EkoLvMmerWjKVkXNc2rjj9Ivx8/dyEFQDamlq8rOvTtmt28B" ..
    "9ejyMAYeq0UPmW5vt2SiQldazX4oXgNUeZ3vwLNOfhQnsi74zxDZY8kQEAg71BorUgWNprvwrGK+v0bs8bTRC3rjEFWHHJIzQ18fpcUeU2xCkDtxzC8FF9O+" ..
    "azx6VNIGFbAz6SwuZgDa6GaZGPrK+l3NhZUN4ZJoE0dZGfZLDq0arxuTLxc/RVARRl0vG4GnJ6CQ/DcpMPIF0JoDCKAkt5wt1NgeC+4en17CQRiLROxhCMSM" ..
    "M8kBZgiuH/06qP276GGytO+3L+k6sMlX09+ix86T00QC2ELnSPOiTt69sJgjE73vxXf1S1cpmJ57aheypYSsvqTIE+qzHWbg/4p4iDHrIQ+DYgAoXLtFvrcS" ..
    "4dpwHbfthFpBGF7Z7tRb31XrJZMMJ4ZrkPIUW68cSlNbR2V9DxArqCb38WyOHxaDkrA9v4vXsyQSm0bXlzSRoW2csrfnGM9lp7LZ2C2HiDFNK/vIL0NqgCVh" ..
    "otDe+0vtuNWIT0FfNxD9/dBPfj5tmKdLhDTrQxEGOCUK4T9Bkktich8FzgYkOombkk3p1qs/PI+x1WLN7pDUhL07UZE/uB50ALD6HIn/5RhizRuCjwKu+wCM" ..
    "a05z95p06l6ZdsLVNGCaNRGu/96ONF/rnzjNX560qROq8faPHSLZviNactWy7m+OjIULljPn2mZL/tHSp0LEQ7vjgREu90VmogI3NlNVuqIpoAuhYW+jqhxK" ..
    "jW2pO7DONakrquzFgx10wAOCg084bRoIuYEJH94frK78+JAA/vV71MXRs4Tp9v7yla24gZYyqWIAnYvf2T2fTt15i+PCSwOf3wYYM+hk1jYnqe9dIjZpxQhE" ..
    "NhdEMzAk8ba1n5CIdV8bm9YeYyMzCcrIkQ/PU0Nk1XMihESlmL2L+5KgmUYw8ShTFU/xFglh0ShtL5g7Nxn8IqcHaVsHo2biBTz0AC1bN7utoT3KXLsQUEPr" ..
    "GqC25Q+QrpVK3+O5JhpGYwm6wnsKLoMefKLc3JsfDB7BZFISRB4jmH4i2Jv+9uSA5ZGBPYRwVrqzLE+tS4Yy1euqqFNN+/5zQMq5m37YIBtnMCH7HcIexiAa" ..
    "GnxwUzQKsUJO/DvkgMftdCCupDHuySaSJVOb502UCJegnPjp2vBDgbENCxTbUPMJ0JwBKmqAdmfzSUo/VFibuvw4BV/jOYPxb5eS0z1FrUpFPOcN/GZ8av7R" ..
    "GnChfzkwyIhbhymXp3Wha6HoV1i5mEIEptxRVZrTlOqLk4SDJ9mzOgXRpROkFA+7XYJEfZ+JMO9+FfPOYEpndsDzCU4pIFjmsBho9My4pleh/GR0sGHMtvyw" ..
    "doX6m+8HTGjRbS5Oc2WvE8oC+h/5S7ca57eH8yD0T9z/kX3jvBY256Ry5yOrKNSIH9mAZe4N9UJiU9liB1jwZxCuhkjRWXt8t6wC+Jjxhvx9dLjBCNdS96ln" ..
    "JYC7j9cfVtTWvmprIA4ZnPOeDr+PeLbQvuWMsgz11gOBqm9RT/5hCQfzQTrKc+AcnlSkZnxx/XjNyTEhWS0391c/zRpJCDLbhuxUccvLxNWF5mFV2B2lo7Bz" ..
    "6NVeyddxgP+L9eIW1r5WHKxgNqbHkSGfO6o8vcEwttlbyxAClGNIm1kuGjXe50FvFyr3x+Be1f5CSoSXM0qAO3ycrCLs/WvqleB4qSnevzNFPcVqCzC1YTmR" ..
    "1iRBK4Et9mtwFFmFo3VhiKjOZwuq/O4loxtdn6O+9WrX8AQOAknGsajywXQffxJ4/RNX3GXsUoA2jFPSIEla1t9gFzZcpkIds5hDIgU1GSW2QeukJOjoe8Ac" ..
    "zg9sgFDoUEuJvzXXNgqLM49yZpP/JQC4/KX6a6kOP4EROWnb5Cx5spkDx+wDUueBA7E/mwcbWZzp2hRCBFXkEylBVkedOAm5jNHAabbE/3Hx0oPpiH+J/8Uz" ..
    "GQGq4qiIAoQD1hMIX8sCKNSe6v8WnsIP0v+3lj+MHw58C7T63GIsmPJ4eFreobV+Omk+w+WwQzz4f/75dlmM743TxBwulmgjjmUJKZp/j6tvAk6tOzwTdO6a" ..
    "EMRfjUT1flMOqp/B1pqCI+0nvjTtQoYpDimPONOi0KA+u5nFOtrgrEW0bSO7FD/hlbvXn3KAgk0GJGsPwGqQ8UrfT5BCVOukrfe1putY8kIXqwjy5MIkDzBR" ..
    "iyORz9SHReaVRC0QvenPjqpi7YKa0vqd9316o5GZgBB5oOITpRDJtapUkmvKYlSjpJaQ4xr4fkdNYLlWJSC8J5oT5D9o8rkJ8CaIYWR9X0tNs+xPhBHzxP8y" ..
    "PHOHgLjZNJZ1VgvWQVZ92uYQ4w845n5W7CxGEWdNMqvpzYi1zKtcz9Jia7XyM079Cfj4vV0f/OqYQbpp0fPZmHGPvTLBXFUCcDs0njv/N5X5HTNUwasT5Bac" ..
    "snOWsKQJkVUmKjnoyGbOiSUSfc3K9h7vCAOXBR7NqY7gzO2sTk/pQ+AX8yInvI2Az6uvR5D4KLRfIFgXYCvv+S0FWJxAjkTQ2Vpg/KJ8lACRZOXCtqE79Opd" ..
    "IFLT1w7EiaH2mvmyKKKVwlykca8H8ByTslAa+kQ8ETWCGhQl/ylnhc2pCG3lr1fV9f5SuX6/OGv0vZk7VzeF286srsQt18gun02nr/q4ibFa5LRdTNTEboPy" ..
    "i4R6p/P0PA4Nrq8r6XGKEMDHXMqM2PLEcZxptRLX62ARSDhda/hmmZdLsu+LJLnkj01ztkCtYhnYQfAoAzbjayCWRrTXI32wOVW5RdV2QG/mpOEpLYYRIWmf" ..
    "ys3bwConRJzYKGrunKAC4durlXOJ2jlvluoanXse5f2enPRToy6ozTZ4ffnwuvQxRV8tDejlKTVjvJ8gdRF8ZO+oy6Cbl4mZzH5/tUj/nljR4Gn5R0tpUOf1" ..
    "ZCpvRXi3RSX4evnHgrrZRNRBOw3Eest//bLRfexSpnchadrCBDBHP6nbUI7ElyVW1niq9e8SQFW9w+pkPRoUjLJQxAh9ewqhgzthR4lW9Qk0AYMJGpWDGDwi" ..
    "doCzZtlrfNjiVVQBFAmHe/Q45pF9EqzcSPkCx2XCK2uzqxUmo9PsbwVw402cdORhPfjsf6nwz8eCr2FvRCpBhLdWaQtIT6sz49rVSxOJcPqTfW7mxBMBFlBI" ..
    "hR6Mghcu5H8AjnVA53HPUBQq7iHZ6twIfeMSbkP/t/jt9YViKR8/PZ+jroDwG7DL1aBXqdufMVY8qHHoM3Wy3RKH93QBb48OMg4B6bcJLwgs78BbF4bUEMeO" ..
    "bZKt4mKbgbuIsajJeSzkS+jCSqGtwEQQGZGfURqUx/0jr26dtE1MjB5ecCTO89ASos3Uh2zia8iimoC1UQQ4Zh3TZ0IEy7Im8xQ4gwIj54K/bAglC3uw9hmO" ..
    "rk5o0GXsP5AEEkKpAGVkEr7Aww1n2L54VruRXAOOIy0iPIJjeHTjBi9Iqy2k60SbIcCNHgzQ4FNDfqi52hJh8HwFXVgVgJl65lq1o9vrnRf+ENiNv7IHvRj6" ..
    "I8Tg+fQKTfLroJ98FLBVoyrQotxTwr7OrZUyzAPcZj2C0lYBPRXf89YkkqAq3I64fLoAdgldU+NZ3cOl9dqBEHKSSSYvdvLcAhZTV1S0SowuqVyvtqC3cBbi" ..
    "a4bA1pfsDmYOqLR8z1ZXG9TEqJfUBQmw+6+6Qwadge/lMW19rA+8maa/vjoKSE95YJf49qSazg34sy3fIIcLQMSIK5OfPgd6xro0a9QeHB5+7kLDUwRbCArH" ..
    "mn9OiLcRkcRPDJM/YITvrFbTH2bfcVar0B0tDgnGB6KvIcnEPjOrXzKKWlJvvvGuY/icLP7L3vXKIxzzYsD65LtcjV/mXHJi+xjGN+RwTi1/gP9cXQBarAUA" ..
    "cmtirFBZ0TJvQfUWTLbfT/9WRy4uVfquIwv7tSHexxOfnH9uhYXoyVv01Soz/JAaCyb5mtwOmS2bJDJ+T29XiSHJ1EU7p23OZxeiaziMn2TKMUjCL9XZhCH9" ..
    "doaD75Ox6oyxTJw1twcyBsz/a+KnVKph93QLD7mo75R3Vr0jnpjWJxPVqbuDN/9yuvj1QaKDTv5c/Sq6q8X0WjpEUZh99wuR1ke056zrQ+MUdEdc14LbrCC1" ..
    "RITnTOLGZU2+ojC8yY9qjZOp9D0iUKwNpUlFLwGdPVq8LXGT5idT2zrUwJ/HU6BCR/WRwpddY/Alsyn8VRXi5uCc1AIsSk5dBJcl807HR2agdRZtj0uT7Nat" ..
    "h6kvt/0sILinb4vjD83K3EJylg1J0zDf7WqmFGs3Ba+hDwAVrnMIR+afklZ422PD/w6QSt7JA5W6XYXyxB8DboX171xouVcO2jYTxsreplydTrOGYSQWAqzg" ..
    "+M2dQOQM91sYUTfGDTpR98zsweDwzTTCegwAOsvSahPCZxPOWUYnAOXirHIog/AKzfd0ROFpEjLOEdyz89nLbI9zcmWQNHY/QvOZHn559t2CIq0ufEjHgjMB" ..
    "ivH7BaZb/VPUZsbzPlC3bjszopJ/iPkNyFR3bCrK0KBRxIDimwpHi3+mxK9aXOqEWkovz12WK4nLw5IUWo3JhLvW0mJUGvk7qKhj0pYctILaaATCz2sXtdVU" ..
    "zbFuYBO/pdbiIaLhTh1K02fWu5tJPRrQcOkfUt15OUOS/HQwUAGR9DAzpCoaC6ySZ41FZfbd4i6TMPLjrsdTxxTl/un+w1d/Th3ZpkfflDvjKgyCxgERMFKe" ..
    "GPOUUogos9DXLy4vwcAP7Ag6Cn6ZbAcAmarlvAXH/g9H2bFtTTVOMEM8/3WEwvfnl8yV14X5R2/h3i4J7Ehi7OFbPleBvkKPyIuVlxkn1HFIyYrzfAd8yh9Z" ..
    "nplGXINxNl79M75BeAz6Qyqj5LUFOh20tfVmo+khVz1uUFx+mAz+TFbgO4L3OBO9eIOvNX1cWV/i+0Q2yrkro31/AyD38iUbuvq1jbEdxvxPjWGkfxppEeHY" ..
    "53lt1smlQ4dPzoYoDNXurQOLGc7VhDGNOXkihVMR3kyFJoJtPoCso4wZ870vFTP5M9pLE9DRiU28WdVDwFyZQ+vOZmg4eV7CJWbQPO+DyCybneOM3tK/n10o" ..
    "iEg9xeQ7Z42MACEoRKkZXo0h4LXw6PIa8TVnjMLv8XhK6gffW0+lDKQGFuWRoT4kPE6DQj8lUAyrwOh70NXRkStCY/mIL6RD6e6Lm/M4z5ZIJ3rdyLjZ39oH" ..
    "HgIYzZweYfh+bckhBtKsxm9TlWc909rkQ2i2jLEM/12gX9dqJwmkVoiswGkwoUHSu7Jy6KVUf5VApxYhxC9Wv0nmQesKUjBprvXlMTCNR98RtnhgfQTSZsEC" ..
    "lOQQFCHYegYB10V0yrOzuVsBDgIUgD+knMhAzsAFjwLjRxCjrc2tpbD50zSxOfyrunM6edisfQ17uLEl/NbX4dm/h61042x0xFzhD0uWKdc0s5ZECHDwbd7n" ..
    "NHoz6tGRsLr/H2jr2EtynuWUaMlyJgrxGmpGdt+6dkat94k7rAnH7inAgFglEbhmH/5QYV8xnIVR0Yga/dtx5hy34+L+HWmeCeEmUUSHlF4krh6W3Qajg2Ia" ..
    "J6MhJ2ppL6hNC6NlepKGq5wiYXvV43HnXmQwujuygluJeyq4ICKc54i1Q9cGzvOcwzkrEieRF7bUxi5vaEamLMhSIJpDqerskMmpEIYG1z/Mst7DixTvx38b" ..
    "Sn/tr7Q4/fCPeDThsMUtzfq7e+mjVtGAKJx+gHyG1R69F7nFg3Zl0gAsFBx88mjjw/5CcI2maOAnjPaJiA6J/u/dsi5aX4Os7br9eC5Y7h3ePA/lQTbNy8yH" ..
    "5HhcNnpoPpU0QiSj41yisPAhmNAjijbK52h3WAhn+3M8iNY9oUa19KooaV4+6PKns9k+zllWjo/A5HmfksO55Mz5vRpnFM3J4Ct9/wl304ue/zGe5CbhEWl5" ..
    "G2c5z2u6w+VGkBtbwOoCWaWmC3MwwzKO64lFtSAIP48mbVDMiozwnLbJLYhcmHbuvzJbVoxWYui3cpk3AHhItV1ocMBjjdig1GG7PJL3Xg60IjtqBY/t92FM" ..
    "Dx2LLBA2abJBwbAVjmEE6FrAtqkFbr5QOq+5jb39m7LA2gqr9h/5BW/aXX25KvY1AcuJsujeIi1nNFsadgSSsWVghLByxOkJnth2X/Yhg5VhYAxa9hWAGWXr" ..
    "Kj6z8UKo2OnwTmrjkJ3t84pvL6QJ4IUzKyp1rgagiid8MyWXwezK08ScgCAbFxHV1jJhYwO2PjigsyoJwp2fVM9Bp2d51DFNnzL7WCV48d12YUT/p8+J9I6k" ..
    "V6NoeDzlqkVRz+wRqfPj0+eSti/I6RDpR7mfPNCzlZVvlAoCOYZlhJECftrNBF4cJWp2nRYqh1Y89E0A+qeg8wXBCeHk4zJk/5rtm5bHfq1i2FvRD3aezhNY" ..
    "o2GYdIK5oYvfXK2EI+d5tWVO+cH5jgEs7BbK10+MibAi+lfGn+i/bMPbPL2JZC42oAVvJl26H/DlmdhzYqzQW0ScSRHgG2+qcrD/1VBrZ+2tG6UySdZiQkLM" ..
    "cApPiYpVap1w6AfjA1YAwavl2VtBQ8YaToVzYAHnS6o650ljy5+JDFzM/Sb6NMguLyzVgDO1DcOQ/UrG0JaJ2RLD1bwHWUdDIsZ5LhOtRyYhllUCqAF/WDHt" ..
    "3Bt2WI4wxdfMXMCojGM3jHcvujzBX4DVkgCFMTfubWnpLFT9j1omjnaa2YCNd/roYUoHLrW1tTkidWOYTx1JDI0rMfyadNLrRllVBu5yfWUkoDGQAJz7p3Pk" ..
    "TnsMcducrBc/bcL0mKkuMebyXMXOQxYo978x5fKrSjIWdbA+V1Gy2umQjQmevpams4izmAnRTHQa+CXFG6q6Q1d6t3/jREzLteurnaInxSehSVW/4KQBzIlG" ..
    "af7TMZWBqWevMrGl+2pZmoQk3a/bFDoEiE85Jpe7FAOemrfa2NUYunodWxUWp/nAbhxcSWU5sklGBnqvSccaE/O6PK2K4TpLtCZ+g+gIJOMYwW0p7LYWI9KG" ..
    "MsXzmCzWGvRfk/Tz12KpqrFIP4GdYxCwcJO8KkvD5+TcMvrBqn4QdFYNiUdh6wvPmMpoANcGnjfJMzS6t2hbizOWUDOFoLhKumtsyonCM2TtpRXzQ7MA/Yng" ..
    "bzCTjZyhMtomtLvd5suGPEgZNedzcH3LrhC2tQhLqqUQuXypo3NNEApZ2ItVMHTZ9tWH/KzdTOpa74iTZ1lWB4QYblTVuLY7uYDvRkNjjo1LOCUdmTXeurDN" ..
    "Nosqzq401vl+Yi1/Gl2T3o1Ph2nIci06CSXzjUwLPlTcv/AB6QzGuQ7sfezLzOHhhlvRNK1EzpdUozIo3Gc9ywmA8ZXHFg8/LzXaZ4jlDgDM2ObJmXypiTJ6" ..
    "+Knc33GpYU9MTi1eaZQplLjai/VLSQ5+ZYeuvVieEpzRsyFdZE58YDTsrUt/u9J8+IDoNIAURKaARuE8GHY6DynaTu4ZmZBsFDrNGiJWvcICAelPRMyYQ6nw" ..
    "f3XR+R7xDy/bvrLSAYKzyQ+ngQJDI/1nseZe5RL0wc4ioM0EIvrqC27wXhbylHLXMXyJgul29DVl3PgUccactu5JsWAEZzlMImHViJYrffhdKkt9GGr1UJcH" ..
    "f09DC80+Kt4HcdR5zVxzPRMDfFnxEN5HfljmICLNNhcXnkbK86va/iHJPSDzSzljoR9pXb395mJbQ19cKEbHVSRH047ItP2OuT83UKLT0T+OlRmFti6pr+R+" ..
    "nCLk0igfjV779Odr1SuYWqMH4tyr4597cWk2HpzVS6gzz9Q6TR8NrRYUxhyS2wU6oGJS6VCiCY6JLX4aW0I24Fsa25PNggmDBJJHr8ZEbDb/aoPFKl+18gR4" ..
    "KJpf78ykUYNLimeV6H3LE/XtrlrAahYpzjemTADN/V/R4WGPQU3twVP8HXMKwpDNpwHKETPyaXbynPhBG9S1a6PPe9dgOZfKdXA0HH94Fw76zhB8fHxlrPPq" ..
    "uvPvYzKpAht5yO2dDBoxe/MF7ymsbE1GU9DteVg5ir6W3lG0FtMnyhUALjgRI6RYunBLM3udrjxkbhaM81sdQUVFGpBc48IgJVTn44bPzqXXi4kH5RK0n1xF" ..
    "OURgXOtgHW+OfWHU9v0O6Z6aaFa+Wa9Z1Xb06G/fIl46/AQ6zSei6ueohSqdIu7mwAtyGOCFu6ga5gEUXBW5DzsRuHB3XB+g9YOORHRyj1Swsq8dziCTBri0" ..
    "JGehx1dOlLv4G/+7UlAVTBcLcu3I+KeMkJ0DTWEqGYlBON2/fVY4Mjl3Iw2tbcTWI55WrAS6JePUnqsIuNewntsdL3xlxeHPtAeCfIjobUrDZPLHEJiYjJO9" ..
    "rRwq8Yr/DGfV3heYc7NthKFtt84KuOUP7jjoVIbzFE3zlOk45tIH+FpeEV5acaphHzfM8BJrkBm8jesgL1JUWikzr41oF6+NLwXirUeTWQ5ctU+E7wZc5RpI" ..
    "4J73cOYAGQ/Q5qUUYem/8Ll14Jjz4+yJWJaDaH76lLte9AQLpw5TGjQ6PYtZ9UE5Pyl3QgF5KtJbb/d9iGA6dSPd9Wcmie2CzptXh8ouIeuTY5wc7tPQTCkF" ..
    "mOl6vfgm3ZoEu8djN+0qXOUaM0H3bLmfSyoqmNZraGW8yfoZIWXyxT651DWdGJ6F/yfRq8Hu9vd/MaT0OuANE6bpLPWf374aIe+OLXjU+Jxc618ckpVdceT2" ..
    "wCvvvGEY++9Ob3YuwmA0C0Iqniq+pZC3KYi4szB3oNdjrpW32H2NuUk8jqmN4RN5hIgUbpd5/Al14CTUuyq2MIaTUcUPvybbmpkEpyLkQq4JDsymrhUVButi" ..
    "qqbGdxr27uMTtg47L87XMgrIqulh/sX9dOrfsZeQhn/HP99tnRdD9H63HAp/xQFnQmWp55YGk1ZxXlKZ7EX529Xu46/ceg7ACtLFvkurb57mQnRU6rTu8XHB" ..
    "7JHaF6wOdHiA23FKLY2n8yy47Wi15K+3qUfGpzpSzl222P3PVoW4t/Sn8hES6jjrX0Qv1zHBrS6LOJi4p0aGeil+1LAwWSxBgXe9PuclqUIUAz6XoxAI+mFL" ..
    "EoxsBS+ccdyiws6jJJgW+cacjtTukQDkKk8CIA/hU/rNPDZjwUtU8tnyT5zfv+DHXs0+vX4rpdTwp0RUum6YPeQ20q8z8/A0QEyeua1aSFPFoPqanbXFN+/Q" ..
    "7H0DzyIvS1MOal2eEIPi73En5P8lzor2Hcauk8TCW8zKmjSLMT3aOHcPRmcHI5OK0qZ5+4A96LMrdU6a4dS6cODO639YL7FeMtd5vaqg16WlcFktmxJiRLEt" ..
    "JjLdRjpq5t561ehyTQGMFEDaS+oB1vjl/kmAAFW6aEEMJVI7G1cuu/xrCYRYq47XNN+LzskDDznMWmNv9N/L1PyQnEOZerCT+Tvw1O0kR0359zLQB7msGL/v" ..
    "796KBmNmgcOu726ee8Z7VogGxnvH7UyuMueiC19N/7vM6O+C0qn8yz2fSwcLEAePJJgqElb/954RMYjqEiyrdE6wAH2DHRcz76qI/X1PlTNmmFcOgHqMf8mH" ..
    "IwhoQwuvA+OgGgbh0jZ9m10/lC+e4frbfDatCQOYKXRchQ4DJq9e0iN1bmNLBAUbs8yzUxh4eSfbjT0phvVO2SpE72E7MSOuh+ZdcsWKXxRxCVCojGwxs5ap" ..
    "fuy8JOuJdC/TrDDIrF8tkbogoeWWzRT2WZ4jIy6fiUM25I4P6ForwQF2Kdn7jlNM1QO5HiMXap4zfczZln3VAiS6O399aNRDLFSkC5v/bNP/dOa73KueJvAO" ..
    "3C3JiKiU+6Y5/q4UU7cDkJo0NxZoDSv4GuE1Il18Q3aqgH0Murp6uCaOYMtoyySLrpKd4aAIGrunkcrhuDXMJIl/E+xFjj/8C4AZlJUFl/Bbu2563HAJgpzj" ..
    "86kYd07fdg1jgxRQOI8JHqxfj6gbL7oeicNvX6pb1lID50NRKPIBaHakhc+nmReayYzjW4dzkiL7D/VCO97A7oxp1qpHq8JzjcUG2cdOY3N+H5OR1tjZggna" ..
    "Ms1zFDI3S27mJ093VKpgknWGFQ5hLFBbrBD2bMlrw4HhKzW7LExdC4Vtr4n8vdaXvi2PV1EcyiKiy7YEWCs+bvjnFP8erhAC64juhLRn1Zv1ARSQ6sI6tw3z" ..
    "UD8tL5wFydT/8MAmrqeSUfjLKwKSfRiMguPIhrmzCEOeBZ8BwJEyhfd3jsdTY/fR10JFVKblW6XkVR1qtytNroln1RsTbNSOCaSmvJpkqDbG3/4vzM0eQU5V" ..
    "6JkU1+V+ks5xdcdO33x6hscd0yrk9Zt2y/rWv7SCVB03Y0lUbWfYCwH+iQqbqpDg11PLWtU0ZL+dEl+ICGji8j6qTlEBpruI0QmWSq9zR7NY6eF1sES+u4tg" ..
    "jbbRk2T2qR63o+AyNOT9mtOvMzED9djkCi4DptLaMB/8nc4bfFs8gBiILOeJOumfh2bMS3Zyqay77khIGDgHFo6b14+JzccP79eC/ymD2+JSTzdGFA2Nzvkt" ..
    "NzadULLITSlagIOtflbY5kR90/fWAKQ/X9NX7jlhIBnfYgH5ukx5tq4RSO+IySTaM6g8Jxck65Vd1gIRt2CbTL/xm43unCUi0WT8U5MvsAHulEpzZHt+GTV4" ..
    "pScpn1m7WRzISC+oHLwG8nUwichDMXk6vxb/0xGY5k9IRuWWjcrENMlEq4dlaT1uBSSGV1BsA9irBKklP1fovnRUTUILX4Dp5Mqo2c2ABmGLegX4Cx51Oanp" ..
    "uzxBnPrNwT95Ni4ognNXTmAvPhFE7SqfBi6EGodoCUzYUNabHgoTtsjYbcxb2qT9XN3hPplKpekbWowgBoJFk1tIKcWat2lMAlUtNxXzn7tJOKfKO0twgcHw" ..
    "HQ3Ik/kvbVtzfg8mWgz0R0JALfJLMg03xMZ89q4SSBi62RacCgjT3hCufCrggvUuHDRnIwsO+LfwOjvENrSfOabyq/AKYzDf5+WlR8dyUywL29snLA8kGPYS" ..
    "v8iE8scILVcNMHdx5fAe8CWYU0lrHt0i0Y2i56aFd73eXlxPLIa8jRrR7rZ7SFLMQX+JIn+3H7q97w9vMciHRlZT2DoyyNCY3xp2NTjo5okO/uF1HpmbHe6q" ..
    "ElRdA1diJp1NePc/vmms6W2FjgtV1u0r4SVhjjhvvbo14HLJaMbGdo8a9ygmuWgJRtFowdJoUfs7WOiLvf/6AbloPoUz4/dlY7GV3RqV/0FlejaTPJRRcnEz" ..
    "SzqJHs7Eaq5FWgW9F08FHaocfkwjGb87PitsngcqAUMnPPbq4lJrxOnBCKUMBjmgkyi26420gPCVYNBviT56zYbK/Y/H3UQHMF3XxK2yBXhqVGkyPi1g2J9t" ..
    "XYflTGsc8IQuGWIE7mG8Mbw51dlsjUY7JLiX4bW3k382J6TNPkbdsbFX9sTvfHT7j3Rr0nR/09jykoruttLMi2q9eaq2L0bFTk+bgPqB8Jd9qOyqTnK9t0A2" ..
    "WnLvOB6sZSzrFruEFXHzbErHxUVKaSe6ff6saVN1dko9FNng8XicbhRu9uIgLdUcVItgONScqd3rA6o09UjpDOpRTTqDFZlFFD/O3g7U9/IoZirBU6vAZmY2" ..
    "XgCfGG/Vg7yb220WDIvkdby1SzSsUuaxk9f0HV3KZsfGTX2k6Hc5E5Wjg8HcEFHngZdIpEq+igRG488W3Hoo3djP2E8thXHeRKZ11Kqa1n4PsJgqouayHDm5" ..
    "v/h3tbetiwZSAYiZQXaKrwS5VcrzmPl37baS9v9b0UgQ9cAnDuV09d9NHkhf5WwHZQeflNA48sxYQ0kpvrmwWVEk9r5PGkryEZbmYKkOeDq/2l0DmakLjhO+" ..
    "axUkXE6N+HkNhdM8ro5KQm0joOAKBQB5i9zBb8NXASrlXUFvVOI4t/DVyiO3CS0JJ7mp+EgzQ2iARsLIaFEGAcCDQ9xQLpNCFGNcZdKRngPvfdidpsMJfjkP" ..
    "frH62gzNH8Q3fNVSyYqXBUEO8YMJH/QZdGDpatov/O5U+A8LW0sXrvnmkdBrdWEg3ALfai3mHuVMIPyU24u2pcG/mU+Gb/7JaaM2CWKiluImzLsbhNfI2eQz" ..
    "wQJV9kSskWF1vPk+jNuFEosdHB4GEHEvGTAJhUp1+3ACOXjvspx5MRyTa1JXMlSpUB4oqQg8ebjYHAQFjnfsV5LNlYl3jCsFZNmJSGLFFEzy+wODTy3VMTi7" ..
    "aDGDddTndDBKo8ViqZuiUdSWycrxWrFZoPFv2vKTVRGH6ZWl2nVSRcloEvzj3XYkK48pkW9KwWvwfVjoCiZ1qpFyQ2rGva8nSYKrgfqgirzB1cG88YYhfo7G" ..
    "2XFXOBpsEPpwh8FsZh7UFDwKUL3j7g7ZdaYSXqaZdfayaUT+rJSWvuOsXyp1O98BKcLFeMJtNSayXwFDL2hjPqbGWg2d0m7iZvzhyLVSmzfD5V6mKzv81vPL" ..
    "hvrm6edgsH6kIs7mNm/PPSiL2mOmcdFv1eyWus0b+nfQkzcyqogR4QBxq20czgJFinLZ5lDo4welgtDUfERKAABQJVQsN4DMc6ML04m2OIsW5pPo/P4FNUPy" ..
    "Nd8tYGV+BlcKV84GCuSjFjn3a8dFJ1Cpnp16beMBLLVQn1RDOknB+7KRns7mIAMJ2stQqKeHpVY4vz6ETtnAnoqzTJi1mFbuwkF/tCD4HKaDFNT+2OPzwCen" ..
    "0a/feZSMsLiJFWczY/ddIrhPnHl+OIWesRS4kVeoJlRmWNtDFGJe33WiKslRNlDkD9wNfItnFj6KhL03Rna31868FP4SAZrCG2fQwPdEsl67zAVmbKLODpZM" ..
    "Ss7+7tKTRVVlK//v79HVmlHA3qaqqP89/VugztAYjLBaOXLNjTIRPJ/Qa3Bmceq/bgVw+Vua83op6HTtUYgxu3qIW9o4N9eecCFOS0m2TCWyCRPYqge+zLKR" ..
    "OLhJNdmz+rumJ3QvvIO2q6tlB/R8LuszPfGu0k5nJJtmJyzYf9ITud6odTUiwpKWlLWUUHoqj2Q+JeIlNsZBO5EVm1f52+rwW6EDryS0mFJBb/rLFZnmz2rU" ..
    "qfposdcCNlSUy6mBbYWz0MhXCxOjvOC5Q/EE+T10llyGXdbelGcTIR3pCiqzBVHpPAZc7G7zrhbgOm5aJfgTxQnLPB46VJf460QRfgCnTarj2a41DGBmMCP0" ..
    "wjI6dn+XZFi/54ffbF0c8MGCNdcUOBgAWzgbtnSvsOBNYQ5YfsaIYIVjUtGyi3ccOmeNYrtrEvabMxUSIGSoF2Mbe9JC6wCq4H6RsLGDAyewDmmoRBkZdWf6" ..
    "/iZpih9nOXEZLb6vmTWw+E7ePHGFgoA7pU/QLzrv9q7PgP0+5rEhozWeXZLUfsvDMzZjq6JJrENplcSVMCoWk7LPPb0gds9ZhsssEx1mMg0Ug4n2aBqrWBEJ" ..
    "nvB48OLPdC+129bgXPMS1uiAGYA/x2S2b6sY7xT7PZdwQWnoMZPeueXT+HUtbpIhjNzN9tJE+D2wmCs9/cwrxMDVwHLa8WKXLkbuQ3cJbZsCrfMjmlCU+SIR" ..
    "H/KaGmIWXaUqWmC0hWrxNd/tFQah2QlJ+ads7K9r90g/BduNedwCQuGgsGZFXAe4ebPvlggwVLYDBzsyScoBbQhZv343eFsIJo5/h2ceHSlAf9XAaPQ+xdfg" ..
    "qbOrEB5J2Ba3Q2HQOsoEhP71MPdDTZMbS05KNK8em9MM5sb+Va9SOoIwWZASHw+V6nw8Y9+vFRJhZkWTJBzd4dOnYDEINYGbEXUESGVisMkZbrAAc2vbxf3S" ..
    "hlcNDImyv2I/nCd9AARsragdH8cBkorIZPX9YcJG+kvNlPDgzAjE2jUwVBNhRdvvmGGWp1sddMkcDc5tRupsJmBmn7HIq7E/6fSnIHznx8/Wnitp5DPI5xmy" ..
    "ouETWpYM2qg7fONDKzkwZ9+YRzn6FORUuNXB1bYCV1PN4jduX1MkAUzYo+tKJxnmSXcrB2OhOTx+RlRvjnmFlax/EZGwBJWHhdEbQa1olSBULgm+cwMs+6f7" ..
    "m6D5SVlV7ZVq+fHUReHMDptrUIlAQhhxy7IKnKM3o3Lwbln4U6HWusLvFjDE9sB6clqjT6Em+cszwQhzXz5KqHahQ2wt+8+uK2ZUSl30MZuhlp+QnnGnC04x" ..
    "NWU7BA2MNd6aNDFA2QXSL4rsJChmY7+iTmGztbyTlPwDB2+f9Q//G0dkyh5c1yLg1hazZCRX4pCqPKlrr0zlRQlhSJlgRa3ldEl9k+gKS6TvRp/Ki4hpFaUu" ..
    "7g9ErSA3Tvt72vGlFoWwg6nbtNVgtsJubjHxFqRk2jJfnRadRvrnen5kkx+yjTXVhGFBnCNkcRz6eeFUXcgI1zzNajdTclY1Di+3/8LU8bw/puOZ4GYGKqDi" ..
    "mDA1kzgry35JLYNWMS3H6/Fi+dtH3ghM49Z7W5PGN4mhCt0VKYfNsbvxip8NHgw4Er9umnJv90EDTr0cLXMegwNN/Tmfs4KT+T8J8ki/LGcaneXHu6gBz0Zu" ..
    "F66mVDrxKeUB94W5UNHAu/y8g52wxt4fwn/KImy9c/Hp790Zzc/K++9xP12bGJamotaGin18DIXtqLXPeNuzngCTgnZtVKO4vGjY7yRe+IZayCq+wl7qIflZ" ..
    "G/pMRzri53ilYy2TvPmQhvuwtbqGM48LO6ScUe8XSlsBN54zHtJ1bstZHCc0sqAPV4typcwti8ANFEnnAPDtdBoe07qwCNwKttWJKKhbXv35mAVMqx12WFT6" ..
    "Gr7ZpJ2hyC2n3ZRGPFytHAapa4oYXtfDTAlLtY+sTic4r6posXdCZoWAdoHwKraHTM4VKsx6ZaN0SMRlJlQjdphwI8jP22PLYqbCze7ELqJ8SgraMrBhfqI4" ..
    "ojf5IjS+w+cbSIJ5rqkPaRlYJ0m+aqKBF3tyaBs29yS1eJW6CLNrx9R1/y2dqG6SHoy8bRW9FjNTsKSRookIooGEKN5G+R7B0e7tLX1KlIROxp077D58qc4q" ..
    "uFnUkToU0QfEWQ9lAZYzcWRMZNqvVYXDLL+vR4KtAFENMIwNYnqGBuG2zSCG54tWwi2m68m7aRRu8/FM83c7MP0ixRnCb+3r/DUxKB9BuN6av7/dB5cm0GN/" ..
    "xeln/rtIfhN3aXeoQBAHvT5RZdcsjG+Fz3sepVmRZ+Ez2eFnZbs7UGRgKF++O7nGCH+xiDA7GMZjrf7ZmVq4XZMMVKKUI7fcn9z4lxRniEtlWw4A2VLX4QAJ" ..
    "Vn/j+VHB60Ln/1cgKBNwjJ5rHkqL6kO/OpJlygVIm4+bYcOwKiGReHJr3ZPmpPXmx3m1uEs0yLxrNY9mcV8FrMO3v4NkXyk6WaxoMvy4QpNt0SNcJCH4JI1s" ..
    "UUcPV3H9ZIh67l8TWAwRaoM7q0TViPPz9TIPxizHi+P5dFomyR3rAOwpvN4hAEIFpHVs3vclfnBRHMgRMBMLUMbJI+ridl0uRDpaTsOnJ+eY3YE4kTDeKoP3" ..
    "RkNb7PU9gWIqzzh+mgJPVnMXeAtglrPYsvRmIb2tGaE2leG/wXQrp8KgpWYs57ImVpn9k5HTQA+1roQT8YiUJwmIQtEaMFzCev+/cYM0dBkhHiDJTiNcc5u+" ..
    "vFv7PQTqgfsvShdex/Ny9w8Cuoy8+KYlfWaG3Rr9rIoAAV7pDchc+4str2orJM8jQUKaUoHF4LQyz3GKFoU96oKgAAiMPt5GDOCpMQs74QGzyac4ORvFh6wk" ..
    "SIWo5cRgsFzbAlu3GtChRX8MdI/3G26I/e8mTIkDIPq8kxz+91x5ZctMJNOG7CnwSKNK7rikEPNycj6IsDbN6zLvZolhH+MZXKZv+pLutATMg5C9XERRr0vx" ..
    "oXwPhErn9weC9QwOdyQ9g2hHeuNtkbdLHsi++EL2j9HxFhxWgkX9z3uc9StPdzkv33usafU0f+UwkmuYAyPVEQpWvw1GBu51QVSGaaH6yY7opKsJJSgsM+Vr" ..
    "7DcPdOUM6AtgBWUhR/pRFusnhXFkeuO/IOXf3v3pfpIxxUB0fXWk+fZIePLsNtgT0RpkH6CWHrkDTNpBkhSIIFk7QGI4qY3TfECJEjoLvvxUFgCLFefEe8sf" ..
    "2CqqlCVC+az2IF/UPNDwmKuL6kEsuyojzK0Yw4oETjxKH+rB26k3//GwsNZS3TSjM7xHQvPc/tTMzYPrV182zLopu+D8IcPGmBrv7YQKXvpyBl9cuXfFGJcJ" ..
    "qu1x389JJZQGdS++31HTpOugjQG5vuBG3d/Xc7yYp89su70iHfyX4b2SjebuWYqhsil/1/HtubGp0FLuVklYSVe+flGP3Lbk1Ihr4KPr6ABD0weR+hnLR2kE" ..
    "L1zOVCBbiy3c98p9JZWs8lxnTrevlZKXvuGBOELiUSpHZsf9aXFc8Ydhra7U4jsxfic7YFFSStw4RIApy2WYbZSAorTKk69s7LG4sDSGz737AAzXdf1YLa/c" ..
    "I8ZdjqqjGvWGRM/6Or+N3xPD0RkgtRLkPPiOZ2+5kOX1nPaWKWFsKiFu0+kylezQrru27evaLe20JISYEIiNj/eRXTatY2zcnRIayVkTG9WAmOoYG+JrQBQM" ..
    "LUr5iKcaN+oqxaBt/HrFovBgcU5y792ObkMPgxiCbLazRhimi7vPHTkJTrdSKSjnO5b0bZdTW/VNC7ef9wGPzW9V2nzE/iPXMoGTKW3IDkNRh6zwrgMmrwvn" ..
    "G/s8HcBD9geKICy50MKdCPyTpSjn7nthHWucsDSg5rwd7X6qmDxxZdhXcxnLRM871Gr58i8FpdMq2GJ324U98UB2RBkwZgGWVz6MHNH1b7fJLOcJDBMPB4QI" ..
    "7aP3uN7MENbo4lPGtKUQepSdoJZVfBQrassZqyirIrHZ8oCLBzKQ4tS/BtaueoazU8MI950XOxjDbuW5VEXkGS3QprWU2oBD62h0EtLSZGdsjNpfo+P0T6cF" ..
    "ANLbwyqadCkdbmC2W1wXls70UBVzQ8ov3DWfln2s5L6cy4+6p38LwNKRIG8fm5H9+KA3++ScSVXYXhVcAhLJGVmLwSEhyXP4K4nffuczFnEkadHh3+mrFnsn" ..
    "6B11jDUT+NM8KU0N1lIY9xTAhHkaEicLgQKWXw69X0RqAT1hDE7qQ00lsueP9MckU/YvQj8ngzyf+JjB17Ge3A3RErA9+OUK+z0yrti9pg1A3Pn5toc4itcc" ..
    "1tf/bdWIdDQ3lpgi3ER0cFUK23m81+t+rFUWd7cOWToMSvnFcSvhql4CmDmPlIgSWhqBgvs+o6p1ARLvNwiCaAiJCWKveWcCsXNwdD9YgaNxd0dOvM55BmDj" ..
    "nUBOhkN+e2Kb4pzQheuvIsFAKKDVSssANZb8kItVPeS+9K/IrxkLy5ALkgMlV8RTroFTbywXXjoEphWyzAYRUWcWgnfLbqz3s4VjvOUBl8AzZLoQ4jrzWdhR" ..
    "jXzZ7DW18GslZuNBkY3jek6N2PNSnrBtSI3h/nY8NbK3VxD3bCVJUJjRzFySgsfv+r7mCQ/iAKtin2tmr6ul1b8ix0Cq+GV0BsPKhdPHxz8qAt7KmyrB64C5" ..
    "WnxJC9QH5qTWgAiTf8uHL1lqBzNKJom1a4n4Ybt9MqAWIkHyNBi/lyW+9Hv4aaw6SlMzoNC2HUYpxShA5Ws+sMr2iXcVLE8v/piOCz8DT4SeWbRKwoahISIC" ..
    "gar8w/R3Rc2gSYWixNEkdu1xJQW9XcODGDfncfj4LzypKqz+GVXB3VMHnchP3aryijfZTDDTkyYnqK9HR8I5mPr2+eIvF5V/v1jb2VH0YcvC40E2dU3nf33p" ..
    "iDT7Ml+83wWJXx/w0/HKRSgPQ1NMwkT+EPEVzCKvWUEHy8OhmkDCnzHVPLbmHDJtANyQEX5/g0v0c0pF9P0o37sQPxi2WaYVooOUdvqTFBzIgsvrefExMYeb" ..
    "c5BVuuWGEqmBBqGKF5tl0PyLiOXDlpE8IAwiQtejEFt7CTC2oPp5xy4XZMBkH7PrTJY83n9RyHfsJEN2dRAX0ybxSBuNAUPWvYc0eCdZe2edtmo3kAaAPi3Z" ..
    "oFtNY9auNbui+1lEgwTFGjkrFhkIZrkoZdgOg3HY//zIn13G40AGsl+Ce/XzO0OY/n2SEhvyXXmu7hxBgTq5hgyeUeiL1sgoGOHwp2PTtZwKLxcSP1vuhr1F" ..
    "CdyYCgGmSwRZ5HD/2R+n2U1h0nFCyFdQkvNgbSgRySXqNhZa3JHoWeC9FctvizroxTmZhib8DjO1F/4Ox3qSVJTFWPR17JKoTIsdW61zCJuDBPxROoFR/lc3" ..
    "tmRKsAxLgE09UW8zTLtSbo22ZiaSJxlWMCLUl35S0cJtrbW/99dAVll+FbqBM4xpbXffYElJYw5yZu6y3noPFNcNnLC1BmLiHTZ1ii/0WN2q4jZ8eP6/xGpm" ..
    "1qEq9Fsr37J6ug2s1M0yI5+7p8o/I3+UvnveagQnSBRdsE38H550gTVtzTJCeBOu+QPftmC9R4XYoV1uJdn+6Puebb617sQPCfV34ijoz28kV3PHmg84qmVN" ..
    "lGw21Xv2Nq/br7tZn18qKz9ud6j6X/kaceupetZ7/89acHtsZVXBtgr1a37L8t+VbaONT3k9cctby3LQ4Mv2pHsC7qAAXxs5O3NlGrSnLEWcKuIN+BeHMwyG" ..
    "WMrJt+2/CDI7N0fMyFYlCqTrdQiDn7fp4tEH/setjfplxinOrGk/IzjAsBocKC0zXS9wlx5pxcT9hRRoLUh2o0LW/BCBqSUA/kQ+8QVK+F2JtrGB19X/Yf7R" ..
    "ncjQVBlo4rG8Gy2WBE7CvjwF9UBa4oT8DefNRDIYPpSjLc24nc71xKVhlubAc55WAJeedWs8aZBP+YYEAPbOYK26GszJgha8VTyc1uN4Q0vRBfnUuibP9g1W" ..
    "x5Epl3AaKwH86+D4XQsQqEMfbaACnyOmMxRZx/9ReqtEf88zqvA6gjUe67cSaeW2DFWisRfC8/F94cLiEEYgrJXOyRDklJbVdb2+EsaXQeq8gTlgOF5zUOuz" ..
    "RP+UbPSuNMWiZHLewc3Nj1m+EZ8MOXeeU4tR8KFjkp7zFRgnL6CO7KSSgtlpAmGKrf8KKfYRV+m8TIQJ64bceadaym9FSAxhHn0GFUpYByHtgttH2OuICPfJ" ..
    "hOn0Z5H99/ZPppp7g/JXfXpguFC9tX1RWJZd8CuadCiGHy8fP1WHBkkaWoE77QMTR4EGl1QwT2xEJf/lZA0rqcraCmKfnncS2dgh6uTQriB1kDmCKmqKNRpo" ..
    "un9Ltdjlq+R3PEpc755g/8U7KQRxG+eRLJn+tAxHeavhh1mS4PSX33Ji9qtxNAGOrVnVniuDLBuwAJmpptE7672Y9WpTNCiiHY2vv169j4D2qHdaJzTAd+m+" ..
    "lsDk1CDJVL0G4fgh8V68ZDUNAzJ/jXKYjljGOM4LKS2vn4f0jKKJz6KhH7hGQ0rMDqKcPssmZuU5HkjKUubWY5qqxC/AKh3nrPgegDJJyCLQK6RToJstMk0t" ..
    "1KrXPJ9lLWn4L/vRsqnrbycPFbLAUILtehkAQhTxd5WTd9O+7FJITGACuizp/OqNlZ2WD067ECqPyLOicej2wk3p8oAOZsB2yCJJEiWrDj9SReq5/MqWz4eL" ..
    "DJ7n2WKePokOQxg71lta+97Mdw84tDM7syRRorFV2dGIbZSK3LzjRWngX+TDfOuoxMkrTPAYRf7HSNZVAuwP0R9TfIkEpBDPQb3NbuSU3aazVRLwzl4/pfci" ..
    "LltJflmPvgDG9IWBj/DQcghYS47oARkOp+mSbx6LzVjb3d34scOWd7ekMmYzG8hTBNQifxP/O2x9vIx1z6Qg3IvqWd5/5rbj7SDQYBjsqET6+6YTA1HMH+T6" ..
    "u/G0+bHS4CYH/VdMuvNB1Zm/krfAxziw2JgbZD12vNxlvubQrEDu13wrXXnMqcJEaFDJ28cZ/198+35YmY4bv0k1Xs+ILFQKZUidqYrY2h2qnnJxB6+Oifl3" ..
    "Xgb1ZRkP3/jAMrgraRako2mmw0jHFX9ZM4P1w2/kX/QrLTbrflzLPm68ZgbM5VooWqB3OCu9ZHPbvRLXNhIOMYwsf1i5owf6xAGRN3NaG+ka/oqxi0qqpIeR" ..
    "uOXmjJ4O/TLHYLpIWsQilQizU2Z9uU1olbSSyamTSaLPOAqxUFJi//GdJ3D6OWDXuEZrtijF05zJEJjOUHzrMGMViexfIhYFO0fgOo8V2Z73qj0RTuXMvvQn" ..
    "CzbJvqVsr4A68FfKd+BluHb6O2bBM2el8iAf6lwccJ/kj26j8g5rM+816eJiGGBVrCOv+kIXEiGWGGE89leCqAQyufBEOrzlwCtCeTWDya+sfvufrhwLF692" ..
    "bW1Y5y1HQFw7FYK5EJpJU58dtl4+5ssotCnbetzEL1/iteHQtD74wv9nc5wSkbegrqJJY+xSoe/7vgJXAvGEb8vKywORaLcgopTCIrKhL7e0fYbXHu31Z0bD" ..
    "BQRhKURQi1gnsOo+wwD/dcU6h+w4uc8F6qIR71zpuD9zPCYHPYbRNHpwYqz2C9dozLPeecG8P9wLKIb7LpXy5nQ8fY2+YXhyc5Cd/m09mpgWlP3PocXezw+o" ..
    "gmBZo3ZqyrCcrG57imnYdSVSyU1qhv9JUpcoZumCtKtuh1X2CZya6auwDqJO9RH8zJGTOeqBRfS62lpHXnNPTh4C1H8PjCNLFH8CDolCSEnMIRCbCq9njAIt" ..
    "OlYRVwnnQSkBkcngzmmcmW5qo3p3SuMHO07Liv3dVEwfo+HEbXkpGy/d+nXu/9V8GlNKgWV0ag4Iyg47/630q0+I2IZkCGwI+0f0wf7ptscv7QxVJBOEsyH1" ..
    "84/0ftpyXd6JiDKa7ZXhMaFXGlEuAsOzmtblG/J0GKq08IfRCuQK8J/c0+whR1XBFNpPmKdgi10x7VGTDQmt3vQDULIfvIiH0A87hX/u+TQJ3seLYTBENXd4" ..
    "TJeKY+V7Rb78pNEhHWK4WA2aW9RBq1xvM9BF+1NwIRisVMvhAE5Cq7bJ3nJy9G099n8dHRqz7ImprOcJyY0XLmQRm4INeeUTdD3EmCfF9eInKqw+/aQkcyZv" ..
    "nQtvgQ7o+P27KxM/dVofDA13NDXrGx5YOmrzFfn8GNjGR/Q8f20iJJk9bDkLHj5pSWH41Vm14epnk/C0Er9BL/edMi3eM6l6oXn3CEYhJpxeCMJdawvwlref" ..
    "MbNBV/CwKp6eJMbcu+wIXSzn07RfAGhyj9ccuW73+CgEjcIBcO7zy7kPMVjHdbXbtP3RfaLVN0hsYl9jRbvUwCPJ0kOVvEpll1NhGilkOu0WNfwia5egMGBZ" ..
    "KjxNkQEnBm5TPOfbrGIGGqzmysjFZDsf5M1Ps2I1nHILYHudUL6W2yGaZEPFGx7tV3eKlZRKnDnEqS04ywy9MSbyaAoGvSnz6If4YZigcn6/CbNRAIGBnuIV" ..
    "NmkzmH4M2yf/J+1rhFt7qncvCHMVQtbxIP/boWqndzLSe5mC/C2UyG+/cH66AH9w1eUfbafxG470rUjVm5tLOsKQEbJied/xDKZ3aGVTR+kolnV52wf+uIpK" ..
    "2RKceNYLEq5l3Qy5LijaqvlpuXYxidN63rXvlp6eu73N+GrdWkmTzPVxPdFrgxrlT8RduQvFrr0rHT/YNtmE49VwIaM61uzrCRHzobg5df4HdXIEDzc2K3ub" ..
    "rGuxWlFutoX3dcGk99g13JdwUc7l+lmNCu+KDCTTobolciYjG9zi9QC+DeBhjczi4G3w/dEEwgS+BQ5i7BX960DoW6aLsRz0kDALGYpU3XZlZvi7O0zkPuc5" ..
    "5/lPeCjyX03Pu0FsXrruccMp+uEC85igBYc1nSgTD6iWf0vJ24O9tyZYyT8vZhD6LC18P+5r/pyR/E4eGTYZi8ZCVetL3gYRC1DotCjBBjDF9QT86RyEgrjj" ..
    "1u3+Moh/zAOiP8mm8j7bty8aIwixXmHbba3bSaK320KeL+ZXc5Np2dbi/NHOLWSqpQ/38NVTvSNf145Z6ZgjugSIYFhjgWnY//EOAHfSSP914nvivBzm6JER" ..
    "DSlgg8ADn5mpfNNtFIpTC/t1Q/qwNQw1f61bgYX3DE3v9LIFePNpgmXMxFYNfxkd3wHzVoctLnm49RFTUGvDJtwhLBFzn+L0LwOzGutEyhq8iAtlR+eHJQZL" ..
    "VahIx1e7f7nM5/ib5dpVXE2/N1aDblgNbMEx1UFioprFayUwW/b3LFZPvxAIC0OzF5nE0i9/kMGXzK/Jy9AtyH96yCq1TNTr4eykjrpm3/Qmf0ChIEcsNp4K" ..
    "GAIPxcp3hSne6WJt38gJz8LRabzuXF4ABm5Ps/kS5P+dI9OvUVc+SEolRZqz+vRMv+KyVP8TtGZb+fZsXxkXcZFjE08yhH7KLh2H94ydygxDREvpAnpfifos" ..
    "zfu7oHVUKmU38y61nVdvqxaGQWHqDZF9Uf2P08F44dxoalWO65RywvjXAFrUZoXYFhrL507f94aZSkcnVuWc3HUvNJYWA2sAtY7dpEw+x0ds1zOm/SM1AwWD" ..
    "vPHtAnhKdFZE6HsBXCcBDJr2V/PnkF4ThdjIK/7NkFQqngpb0Ns3qrJGR53s+V1AXAsym3pQISZeF6VLYfud5vml0dk1YC7MbmIkv4+8f2cGOieIwXgjhNTI" ..
    "LAJ5FwAmxDbWLt056dl0jeJ4GH6o18vg5pUtL2ndlzlESeRLBb0E9gQQ/G2J+XgRtTY9AjEYxZeWrQJ44gD5CAoz8SLB5nyLccJfhyV6bXTn/90BqqgLXtFR" ..
    "eDUdEdEqI40BB0iXbW4iiiVppqSIM8/wOJbu0i9RFtTWETZSuaUz1vNF1OkNBaa8zVOzHoO6PQZdytQlaWfQnclLzM5j+Kf0PgnxovoaNUyNjqC3wy2RzhGD" ..
    "3kzm4q/mj7DHP0qTefUrTGvdhOOb7rWzyqLi6u38CqAcN2dZXZuaZ/Isw6fG+ZfilNd7vGyDUR+4Y3iK7M55Al1Q4iCdEOAGx+oelf/lsPzm19Qy/P1lXm7C" ..
    "rhtqOLKE4rs0O0FQ4HkZsX+3zz3JSjv4A00HvR8gU9vC6cxggiD4iGGq+dpXiLv02vyFtT5cG7qVHAHwLeQbUV4byo4k6UlHFZdHXNIrdRhQ+yDwG6jX+EU3" ..
    "K7seP5KFpxr6wgIZke48/lAEN5FEJXgLys035WkFM5H4D4i2gQx8/N0aqLwzRi0qRoMY+Rf9C/86O7r7E8oIPana4oWu8QZ+YvlJXc+XLvpQbBZus3V2kgV2" ..
    "8nPU26UHRmivuFNEtRBCExk426F4CMwllNQKvuZXTe+/thV26bTFdNUz5DaetmVaxysg+eKQFMhfTkQyrfNaEH+6hre3kj8htMlykYJp52te67/i/VHKhpUp" ..
    "Pdd8+kM/nF/P5iH7TNh3FIcUMLikftOSkcqOekzMccU8sFdYnC5MQxQpTKocGF6/zruTBS8APi2gbyeSlzl0k1i/EywWCjJdldGTBHFVNY7lfR+aUsjfvc+z" ..
    "zBDN9WStsgZxp8B2DwMloXb4PRh+TlvdBxstX3oT9cm4+HXdcg6j28v2MC7Rw1xCGMCTrhETCw3lcpPxP0X254cx7vpabzbOcQhnR1DbARdpeLTvBPfvyo/n" ..
    "w+zMYeyDTMtDESb8ZMUbNsAnA+3VztHqMr9vkgHTpY53I+RFFv2rpxikCeLLtR76EWjc7qIrGALA84i3FeJ1NH4u0xqzOpt19Bq/l2ixsgyghezhwq/KWy/d" ..
    "m+9kTdGybBKBnfhMe56OhwbCj0k5KCoJ9uAQE9B3GAS2TRiJLmRlc8EziXb9aRTI4zsBXkSKT8XlGaReXWxZE4cKnsKXT9FfOgSVkOv4S5aOZGAlSBLUD+Nv" ..
    "coq6iNFBDm2Ipp4xxc/eOMSnVfxtndxcpqSTjPCtHq21IHUHBKi4SshLk3w9JQo8jtgLK+C0ZbIiIc757DDedV52lTPby1Eq4YY1F3TAUADva2rfvuamJpy1" ..
    "i8XV2A2v4irnzjUBV2VgXlmNeUmiTHHzc/BOROmoYv4F35M+g5sxPlgo19KItPb7RRRJ0QxKP2MSBjzS7ZDs6a79Nyf1GKuRi3MCgY9euB0y7Qp3d5mqyXca" ..
    "zgzertjZgpea5I5AweVSkuXRZPN1T7Qb3z8a9kDyopBl1i8+hPsr0aQpOeTPnIGz/MxdkUFYL3viRShlpbK4auPQlPjuKaa2bCRj5AxaSCPpUuTiS7D+apKP" ..
    "jbvwu2RwNN0Zbsv1C95XepjN/XFJxGc//EwVvZnzS8mhvs2io2lGj+vFUKxWwiTOfb1XCXQl1OfgdCTmkEl7f9HTpK4gB/wCiMb/G+K99J5SftAgxnagAA3n" ..
    "KE22qsU+dvRAkX8b/eFvcds4If8tNkA/FZ/kepOh7F52Gj0lknwL7rg1sWJsCrtr+/1SYc6qH8UOP1hBowylAJ3V15DpA99eYDfcG/o5kEJ23OSd1upCVyUM" ..
    "0KSyM/OxaYjURd2vaQpcVwhy4k9Q8haGRC+ISTVhAqLlyMgVZFdDYAfTiqoeHAVTGbvjpBdUyj/1JLi57r4dNWnYT9UVAoVQhaLXVhWd0fs9kdumrQYJviqT" ..
    "yxl2rcxYC+Yj8Rwa2aFYC2ch+RNtTj07bgssIEdFDtdFPMmzNrbxHcR4be0I5888k8FcUcMR4EY60SOu5ONegIqcB3YnFr28U7a9fqvVCfFCxMXm0bNDaOJp" ..
    "qGosrW7NA7R+4m+qRV00diITvuC0nzAPkq+JYQTSZsuXfcAKZrbH5QxFz2LoPWpOlWS+GpPORqBeL1Ze5tKwA6xl94g7J2IYxeIroVGeQcolmH+4WDtH/ntb" ..
    "hvu6foTSnCbOZtg19IAPeE/OynHsrUui1zurdNTiuafed8jQfeWj+zgSyBY1bdSWOzOOTD7nTLI2zQOpUj6ljYYZxBb8tFCA79n1AuNNOFzvVP0A1MfcIuRa" ..
    "uwvSqF4+rXCRLk81QVNI1LFAM7RxLhJzdcvBfCVeftftbHgzu84Ojdz2+93LM+v/y0bPJ24hAtdPupKXFinN3h0r4mw4ckFSrU2T6YWDGiYQJ2x3Ipcefc7v" ..
    "PsyHrZwmQS5ObriHTfTK8YL8OntNVqVTrFJ5XelZPcTRt4V1tKqvNf9Q0YZKbKbL0i5T2leKLaG3silwSYUlrqewNprcQ1RKnZEJRmEoNyYgGbCYlqBMpzzK" ..
    "COBcrcQPizHTfoiLIHJXa8dqI4BugSAHVDjdmKU4IlDTAAjubmq/JcKsl5FNkufpXgwTn8yq0Dk1Z0nIASkpgD1qRnI/xdFr4BLmfMzWxLmGVicGNwxqrrX4" ..
    "jbdR0NlMjzlUqySrDRa/+M2ttQd33QRHZUGwmAvPmL6LYzy0NJ9AzmIc1G+lCGIPGvZWT0ALqx1dqjLs7qFboGhS0fKNDCdsWCM3pkzVgHXKOJGMeBMA/MDw" ..
    "v957SaBCCiglCZombt7RJHd2IEGxWEkTizxxQcvduqQBbOriI6NlPlQWquASkIQzjkFFR4Af17LQybzA1L2YjqUMxHgyMJjtOJ+oCfzcGwgjB4l98iKh40VT" ..
    "EhiOCjsijH546k+hVhGTsQqsT/vmaVrp/cVs91y0Vn8V71xYJMH34N3AGq3IvVCRgzqFWkQz9rFyFVM2/gvqmqF8v9tAyrQCqo31eUuE1t2gSMyZ6iJhcvXB" ..
    "wM0fiuBg7U0sxU8HfDLvltoy7uljgdk50mppOhTXP84J8oFBZNnnfMrD1l8xp2XHFAqB5R8q/j5o6eISBkfEC8n+gXPRYFcC7WrB8UCfr3UlTDr0GUqoVtAj" ..
    "YUcLybNj8TfLdpeWIqofrau5YUcrT5uPKAxbHuTngctNGq36943zhCZ87jAyPN9g7vqsa2S8HThJ2vfg/eduEFpDWxTKViySb0Rlj8YkbqJyZNxSxUDxetPG" ..
    "CEpw51TUeALJnohs/8DfeGDNhSDYZlTZIw2dyssbxSPXz+DXAoXon1zR0XocVbfpYabitTnM/6W/q7zVHBTOPkYagSacu7wVnOUo4ANEBJ297AIpzZ79erJA" ..
    "TnMtcm+/DCur3TrRaf+vR3owFwA1yroyXzPKbdoJhe59ciOLzdMqUd/qT/EVjJUjo8S60xenClesh0V9NXGr7hG8ZqewB7bYxMw3r6wiOw3AA3Qh/AG1WpjI" ..
    "lPzd+8ZVUTwC2gjhit9c4QlsU4KCByFB16x+35D2xqhacuEQcBLqK5+Yr64WHLE4kLHM6LqXXXbP9HhbYd0wThtKdjjOz/s/MzIWPreufJz4wW06np9DudjC" ..
    "3QI+uT4bXx5a/O7f6O3oy+GjdHnh0C+Z7yIpIoDQhBvMOczmbzAHcU3Aigk/+lRmpUNEt9rldTIMNcF/m8BHLm4taFVy7lniE32iR3O96OnEQ01nr8zpg9zs" ..
    "+kOQKR+hoPbIux3XAzt4M6VLTwteFeMVAaFbxyCxAsjk4TanNACU9pUcFiPN3fYDpiFXd+0Tyf/YUfvO7ytUHegZ6hl7oSfSDBjDL9r2fR1oO8Bdstrf/ZbP" ..
    "4oDtoTxeKxw4Y4YVsenM2b3A+/UV0SOu6QnbNYa9bfZinSvOVuVryZFlCSUIC6n6iQSgRsk0TTPPGRnrwOov9WwvvQIKe/vquLkXwodyrmQkkYXpUUq5rtNb" ..
    "NdPYcjKVmmpLk3uMFWSTXrvcPYL5L5aKg+ULRVFGlFZ0ZyCFKkwAWTR1mCHSNiJFB3/fp0gLXfQjlTYHysZzmZ2oooOCNrDEpWmAlKtFn4Ouih9GEnBDwNFu" ..
    "qscMyMqzX03ZistUjoCd8DCQ8mn7SZ025MPawNGK286q1/+2ml9ARpZlklnVYTeQDV3v5NxfuZjYT93wXAIvcBlBaDWmF+yg8lotvpYTmaQsq+9LxZ/0mkER" ..
    "K86PrlgpPkrjbO4DRf5Vwh+0cFdMHNw5NGDqEMVjJIG1aba8wQbNvN0+JtNjZKcQzLbKtro8f7ktq25/C2Y1xy1zL6DnQx/TvDFswTPMznoX39tW18KJPI2H" ..
    "UEB9igvyEyzVublBJ94ZHYZEhrj2hUdXxCX5aEyc6GJdYPkBCHhypLarnASPmi1BmwvaT6lTxhfi61311qkUl5BodoKWsHpfdW1oj+DgvSFgmZPzz4smrvrh" ..
    "hGU0MOJ2MabL9u1TVafCU9FeOZmUXHSzi/YQreLdsdRjAffJyRJnkCSlP/we5SFJDEFgCaV7OfivJFnAFHKBP4ARviu458F6L6/TSnYXhq8HRqmRQCHN06ur" ..
    "jy2d9e/SQ+RQ0lquJknJey0gs0FqXqz4dwShvdIbYQZ9TdhRdKi2udbApFWmV6FVVt4srNrqZWnIc7WJjXZFDjOX6lmK5sTn3UGgLK5MDM2Soi75WTExi+mQ" ..
    "ihpqh8kr8Bow+x2PieeGM5MBdGn/eAVDvJBB9ElQn7Ht7uoE/01tcGRC6NBxkxBar5vBCzHfizrd0C/5E/JiK1M1vMmlk9LbSnr6dK1dppdOPwDgpSDxydhT" ..
    "Bb4m9xHZ2I5b7RuLcN4ESl/NiL3gh5iUEANIsbEBblnc05qPz168Wj9RpkxUvc66mzTPBS3QFESu9jNuXwJ/LBuUY2jp9c5ajPh5L9XqcnrMGbzAgk65Lswz" ..
    "Ozbnepx7XvJYXsQRe+55+IuAO0nxWlrfBSKvdQdnvmhglVkTX0B18vDZj6V2xesHxkch4Swx6LgzUFZ4gWjEAx5tA5190f6VDsu8CnvrbaaKPyDBcuTlUQ1g" ..
    "hEGN+Enx+oZ6GScaUV+JGsc9MNJQbquZW64g8XbBaaqsdEIcpSW4a8XO6pqg2ER5toRTCdODmzSaTtzoC2uyiFx7Cr5ufgkLCAvUIiYxCoY8+s9Zw/i4VC1V" ..
    "SRO2MEuyTcsK6o6dE6uNeEPQXcGfpVOBgJdV43vYnEQ5We1aCk68+HtdnRQYbBpsMuzEtdwL7C9ZgWfJvTyxt5vCpd72bS9B0sXOp/uxCwc534UjnWtV9ZFy" ..
    "NXGJt5bOe7qZjDqIdEE5e6lBkerp7w1yvyxQi4rS806AvLREQpqyMT1ljmmA4+6U+gkQparRk5CXgRGX85QW/a2PrWal+GDQxoeE69sATSiDCmkyD/UHAAAL" ..
    "dRh1iNGBkGuliYq5zYCPcwaOhfL9LsIeDdDvEoT5yf0hnQb9EF+Tlh6DMQkU5tRrTY3ugZL5satOsGf/rKmbY/yUMxbjSRebdP7eKkucSd0WRnEEnrZ2vMB4" ..
    "xk0yDtlJ4VaaF7rC5ZLnpCYXrFoVynyjJQZJFHdJtxEV28dmLCa+BJbS6Fy6SMBauIcG2G6yTBYemkiu3KZ4j9uCeXqXDLJgFGNugVU2MXeLexQgy0EH/KSO" ..
    "M/rbRMxWZtyCVWMK3O6BK3ZyHUouTKgr5xpcvtHjz+gkrU33Schj5L2iKZlzMTQVeuh1Nn1GhClGtFP46dKvYWoeZPlUecvCCrwVfLIpyzAvp3KSuu8wXjKr" ..
    "oaWgC8VtcuzB5xVcrCAAa1w9bWfZEgn0quc39rNOe9RSlCNLcTsfL9vO07+ryUY0uGGEJf4PXou/9pNryLpI0fh608UCiYml36qe14JY+FhroumrTXm+Fidv" ..
    "lXbAHt/iNwBDk/n/aiVw14P6pccToWPylb1nTeUZeqxbAZ/NJ3e8rqFTgqYVY5EmzTAagBWT5H/L6tKxM8upFR3ZgbZAkid5/ZF7G//hkm5AtnwNDqIggLkf" ..
    "QQqhz3hu1fpYkXOzXHSUcJy4WZC/ZByg0dLB6TxzX7HY16UDgV4yJ+dYrvfzpRYIsPid8GRNSqowekdSln0slxQ33jZUI68SCK2o9tT+T23VS0jnQugffwQz" ..
    "9Rpvy6ZJYefeqGzx0C48axnrAXAr2Lh0Lu5Gjn7oFGbZklNfdfsbBch9kj+wzBLAUhmhWvUtIxGUur/rmz/jUjaK0cmeRXsErGE30ICBRUQ9+1AM3LkcXB42" ..
    "1mMKaA9+gU7PK6CkgiDNmITIF/FsPWXSTvbb/0Oa/+UILl101jyuAccSjV14igvhBvmiJBpSzQPg6IaAA3BEtI/C8cSm0fMH6WOLsUlWXm+LBn0grTSn2b60" ..
    "Coz3BPrJYsHh7MQsWk3Y8sFagc8f7FBT+Cyt8Pnjhh21O57/5ACJGG0s+/2UvssVntH/7GPE1KNa7f9+cibVAamwosjYFXP8C7ZxAU3nbYl45eT65djiA5LQ" ..
    "Fz3dIRTaF1jpPemZKejCJLj2mt7EInzrPQerdyrCoflDaIFpywdsbwJINOA4mQ89NOxwSAc3922I37AGCWvpZq5BulQLLEsRnbtXjPhZMS7jimwO1LZv6G2X" ..
    "Hl6/G/A0wclnzO65ALIuCcDOaXU6RSpFdraP9NQVAAsoPLD+cjMvNpY1q9x8HCwcsF9zUm+L2BdG7y4ja1c4Gto7ORASXV8BP3GmWOEEzf4+iXRoSRPjO5sb" ..
    "8UysGbNwTOvyI/BuhetRyDtREHPBb0RaUECiE3l9+DdXe9UzTlHRlEhPS6GY0gOFa6yWlDBUqOxyQ9WmFelC8ulsm+sLCIBPmmv5xzav6z64m+ldzyNlXjbB" ..
    "u5XVWaQMkOhGxiEmpKuG3laKZmbyJ9nQ27rDH9b4hmxp8mS+c6YK6XEUpeSVVk8cxSdSJxzlxARhG/SuHn13wCx9QSSJx82e356FulP28b5mFfre29UnLIKS" ..
    "VnQAaNaCzT/wEOMx/znMGTu+FQTU2xr0mwS6DUx0x317bNu304a09DBjF9F2ExAn40gH+6+SPApLD/kJbUl74dVc/zo1jLnYL5oBDDAh5JwGHQ+CJTCPP42S" ..
    "Rp+JAp+v4Rd3Zuos2wn79zSXcfTww1lWo+WY3t/VfL6B6+TLnMBjK+t16pCfD5zNZGZ2dco6XfyS3b+8izco5CVZOsSZnJfzh5703O3JgAN/CybkUt7vfL+J" ..
    "3bSH14RDEB9MFM0dh6zuydVU6Fdse/SVJDTtkw8AoO81Qtx6EKBhR8qg9xFrYJ3pCkfUmqfo6CqmI9AgB3y8ym/wfwBqx2TKjc3boWGZpJkxOO8GpwxgeCa8" ..
    "FrHY/2H0pQ+bW6FMrsY4AFNHav43UgGJuTfaoAhjc/HUNuvpbZhRAIET4nCuFYXgCrQcxuxOvO+BnPTLTB6VbXMVrAH2tez7FXXdprEdMY1JCyIujZbjfEy1" ..
    "zhimCObud88azx9c25/xT6uJ7uwKjrq51NigDGaJg/3bsC8zX+jMMQAABr+4lRXiEVIjDY/lhd7qjxv3m3aSKBrP1Q+/moNX5+9OdOEsfoGPAsa82GiBW6iZ" ..
    "ONHJ7nyTrIohsvcpJSGsGFd8vWsn/yBgH/XsVrVuzujmyQVAWLuERgOLPywqUEikcS8RqPw9/7DB2kdw5rTkO13iyWKaUt35kdyxUTL7Zs8y4Bpyk6QdPg00" ..
    "Xn2JFuHhvLdlV9gILwZ+/+t+yroTytlOTs5b4wmDXTF3EbhOMLTmU6QJGLfv+YdXsTuCebEkaZhkgVMs04mZOXB9jE/Gbd+AAReEbUfC4Tch0//PUhX/deeV" ..
    "4nmPpgQcjJVoZJKERCvpPTL0C1CFV7gBmkMYwulgrQu6/FxYaEXg3revJySiz/WPiwavIwEiIJn2/1OeoPC0/ns8a7g/zGeDZlyH/S/Z8d7U3eS/TaDm/PJs" ..
    "kiXRpgvunkvIq6oPAriNDyR18wc/FHRN5AIbeo9nbb4EW+SfWiKsoHgq2lGh8DtZf/+6jZuCFc5e2g2H697cP421f3KLto7pbHdk2STcR/LeJqvfYxSXbSi7" ..
    "jN3tmZuNwL6zWvMDdHMc9M8M52kr+AvxemJZVbNvM8euH0FkzuEbc6R/TT5r2euNOGJo0TtOvmhXgOk9O3Bpsbj3BtxNp+l5ZvK/NA45gDonPJWB00/FqUN6" ..
    "BRqr6++59QCZcq+JXK9AaVaE0psNUaDefF3mArO4U8FT+iWdKIYbliOQohg6NLJqxcGGRgS7HghXy2anqWCqunj/M4ve42xcnitBK/afd5Vb8SaGCZMpBvnI" ..
    "x+YSF/ehxfbA5FJs5Ya97krGHCjGxh+4SedqWo6L8X62HV8dNL9hl1UMUITmhISfXIr/ApDRO2WBdO9lDqXHkm5DDyfEKjh2all+QJXpJjwEscGjCJhCaUJ9" ..
    "j8wMiOzMYog/ARlLJZB7mt0ULG+ZEJ/rwt/ObiAM395L4sM9xqjFC2OE0hof44DbbUZU+oaynltZaR+U4ljoF33lywIWNC8EZSOpHUR82rqh+Y7kLH/JmZwF" ..
    "UDZ1H2gT28culxilPb6QuR+P5l3+vB6JDaN3H4UPa7s9vpa/oqsF+wC3FhUuwvgq8Qhbm6SGPAhpRqV3BTVuCV4c334qj71QYsSQ3zSmckI3UKHxZovTA3Zy" ..
    "eq6rV2ZPz+Sd4ysndbSqhyWYLtBMKyx33UgTXuQK5kHyPDvry+C8q+fuW3EAIj2HzEPeJ2+9Z5/AMuJUNoQHTMOGXGSEBTerHmsWzREdKt8/SG5WyaWKsq0r" ..
    "8npUSmf6T7t5qGrFd+vCogsVc5YOLsqmt9HjQVQMetYGvrg2mwDpS6ezRpB0l0BrISi9iXbdsBaiD1xf6/PKCpRIJJVXVvgTuixwdNjyY8zXL5azmufdMMKJ" ..
    "/GOGZZ3BVkm+kd97kftzOXSh+2TZ8S1Cu/3X1/9EPlhdVbwR79bTT12yDNWna6et6DJ55WNx1ifSWVQl4Vch2HaKTpdC3k/5kjiotfwE1ewPIgUuGuiuOBCo" ..
    "bOpn8GAclaT3WrunnWeA2X1d3wQ13ZsQK8SAZgH1xa2qPYmAQ8YCvkr+V1mCcyhmmz4lcOxbXBOxi3uGMvY8iBFiAfRfSVc30LvzVeYwA+ltt+JE7RxQyElD" ..
    "kfGPzPr6jTrg+FO/ug7EOVc8sSFu5mZXZQ+HtJOE/Vw/TvdOKyQgTj86M5T6ZkL3OqmhTROF3NUFx9HdzbjvDnrCfnd4R7XZimWlzyJ7cLdlJ+iY6DFx8d71" ..
    "UjbJFdzV5NT6dnDWtDaWv8kJno//+xZyTZvq3yh1Doc7FRIJBB9T7l9ggFvhsERvjCbolQnOstxUZCB7fiv6nzlU3o0hz0DfTSFJALC/mcI4TNLDl2BYVp2X" ..
    "z5Et3oqXNfbXcwDShfu2sFO17H8CPaxqSMolZPQGydUnDJJO5csBkpzf8SQ642U+OW5o3548F6PNSgx87V4OJE827TBcSs6P/nJz+B8626AHHX/06VM1sKBp" ..
    "xRxGZFct3suB1UVQW38U3ihQb8tvJfcWQqurxOQdtFu5x76/Kyy6EYHhRc+uvm7s8IQhKGQfRmqwLMKbKgh/Fg/DBIft8uPxE78OZhnkcRUUkgTV7dl92KC9" ..
    "pRe2SDXL25x6MqlnlHZMglAq4V0PSxW8557foRup0QBMtHAwGVYZXYQxT6wIIPFhNoWkQWlay1s99so+0BrfEmRdVRZ509+Vafe0tlvr+HaKDlCKoRFKSGMi" ..
    "h1yc8vrAxulQQBRsuZyY2F+Av9HoZtiEMSWCNQesyKS4SYJEH25oJbH55/e6FsG2x9KyCRKzWPfJZTuVoc3e0lBkCgzta3FPy56chc1ne6MSnfKbaa8wHnSF" ..
    "aB9SiaH+r+Tb/2LNF5JHaleMRKPjQ7OigA34aiG0LpvE9sP0IJsiLV7K2xWdHCLOvAzhe8k3ZWSzmWyXuxI9nbaaLu8u0A/wU41I4ftIssBnPQOvHOE3NuvZ" ..
    "IkRcwBKrXmfvChWRcejCRWFO1kTMred9LfeZlBRN8b95sdh40CzTbphSEe/m1wGXiqrhe2HXkNdmO5vRMNy6gGN82wery4NRQ4mUGNCFH0jr/ZvMOumul+iN" ..
    "QK5yzoIz+asD3LzSkdzgFhh1Q8sufq3PPOkFApnpL85ab0brjhy9aqBpBZ1vTAhzYfs+tK56g5aBg6uQCLbATKWtXKS9j8Yfn0UprqI14b7nZ0a6NhYBp+Dw" ..
    "RiY6nW1Gx2JCRH0jtdvHAu7n4VwyJJVetWbHDluwA2FolsQmmSnEnhiaLsUh/nkIPeGSzkec7TQjSEPMqMBwexkKP9q8+Rc2B3Mdai8Wcieh5e7kXaXXjQAl" ..
    "ffB5Stn0TvZ1Kj8wPAR+qLZGVPomDAjvxMpMlvzKRSXdTubjb90uoMbVuOZFwUst1r+m8Z/mdjb3rW+WHpSZLm/dypL/QwP/ZdHGPoHC8pL6MMR7fl/f6zlx" ..
    "XVBK50GbM9E+PXLncuU3vqtQyzro9kBDgnIbzBuFB8M0NfenDHYQBNIxoAv3zCil2iKcjSpLiqEnsafPeVz+FEYb7W1znTj77qbQ7oCUuwi5dMIZ6JpCwnJ1" ..
    "QXoWDmuE38FvP1csq77HLZGcJEVrVBfU46cyarGj7/mCjveGaFc5Tg2k745uTEqG/i7aArfBh5Hw2erD9Cnx24lWH8INuwGrN1o7wcZ2dwGc6ocnJ0wvpgh6" ..
    "Sq6CwTlW8e7zRC+R9S28/vH5BfIlOyvRyepx91D2v4JcbivlHv+vKI53PvnumtDDJ+ebKbyKr+UXsc49L0iCp13G14rti8irw6xeW/3cXkFscaESDAR+LEzX" ..
    "76wnnX2clj/eJrK4LNyWqSH17aR5YGDbYF7cMa+WgMWNEn1hVPIA99iey09zSpSaOhBVHVEYo1Go5LScqTkS208KcodY9Yz7nonPkyHW1r3Ylie1tVGUe4zk" ..
    "hiv/yj0w5seXqgraohR2skZI5IWjtsvV/IUkhu/Ex0m9BBbrhjee1JF5ND0a1TeMAp07Ke/dnqNpvcp42F9EFp7/DkjYk5pz0pBLbxF+irvSuc6+XCgxYB6a" ..
    "lfUMiskvOm5xorQMKQvdw9wY09FWNRzX94bcRS9BFZhfz33weO+h00nlezrLhlU0s5M5rOfWGdKSyr3I+Vz2BgA0Ttqn0nCja3vQn+jbWcblpr9tA+rRBDxE" ..
    "Q8cK2fjp1d783sr/tG8ocZzJAAuY1dTXJx68IrN5JtZ+247iGUW4t948Dg/PWY+f+IM8rPhpyS/xb1x75RuyeYpc0RvGz2dbm14XJHfGm+1DYB4KZXhw6QTN" ..
    "9s9HaisDjhZ6lpIUL2uQVPDfCpO4gQDPkiUZsZ9u5yTJ9oxgdls+N0/d9alM3lFQU6rCHAdGAPDD9W5NjPLVRTni5mCXx5sKMrw2HYXvL1iWE7VCDc8n4ul8" ..
    "m1RtccC/FMttkEGAYsGvifIq6zKQYtWzKCtnjEEychxXNjBt4Zcn6LO3k3kxwpvWtAvGBF8uqR0SGPp7W3s80kYpxFN61nwIgcOIvuofppFDnlKw6LEy8pES" ..
    "qlKGDH3XxwLWvXWpuTfVFeUYR5H8bctN863PrDi6MMwBUZeq19Kl1v5ZQ8nNuguzEmpb15wMaGMfa+zIFypF1Aswt19K9I0jhM1m+8Fw9hsmZnjTpTosAhAF" ..
    "wippOnZVUtl4w1Ojst+SicBgmST15tRLnZbJArom9hFMs2F0fL2qk3Uor52vL70prKPQp4hrSDIhkTZxPTh2Ct2zpzflAgeS2eVW4wzBV8no6xJ6NV05JJES" ..
    "1194f0C3p+tkcBrfjA5BOA/Cs0jm+8EetDu384oOsbQFJq21p4x7e0fELUfxmuaN2aLMQR4Rlfo7zxW5svR9r5p6WcpY8Psn0gZtSTbJVA6StZCMBketHILe" ..
    "aEt3aATc1hGw2l0AV7lAqnCwdmbVrgE9gu2Y7L5O3VV2/yYeI/oDEu5PqZQECpaThrMOyI3Ox23NvtBek5XKtrHjKzQacSPtlJ954R64lDygnICRGqUYtmZ5" ..
    "14Mu2kNi/BqasBpZpUyh6hQ6ButyW8u/YxpCcYkkYOuh0RF4aquZvjihd1cy2m0JVu89xAUMGIjVnqrloCX2oEGr5GV2p6iURqty9YViUDvOlOYo1T0p3HH2" ..
    "s55/WgTVVbj3Rnxzk1uPUtxnm/BYDa6hAdgWL6EuDavbymv/ju9d9hfS3KbFAm/6Vtcdj4/NGSX0HKMWvH0SLm67GgOZ1Soalht3NXXyVe3JxxeyWN/BH0gX" ..
    "W79sEAl29RyNSp7+n4lLTOkwl36I7MaXXMUV6QA+IppGelvEvAZW94HbSWi9w7tuTzeMdaH57oARfSdiooTlwjJxjDWolLEnz8Z1pAHnjpIRTqsowFL6AX7+" ..
    "aZ773nTjDoZrAjL699y/YSgIkRMGcTq2RzzdlKCRERzInw8wwoEwgilySGuguzJ6pwLh8k5d4tuKYjZ88oE1QAxNqsIOsxCjaaSQv3FkNXO9AkF0AI9hANlQ" ..
    "TrIKDbt2xEA07AKMF1HdAKtHv++TjzVx/EF+Fc9tbuZKdnna5ize5NVCbkjvO2jBCeNVz1AMxv9W9T3H716QinUMx1JaMYnbIQ+uUpxbr3PeGH79IYisSsgD" ..
    "XgCsP6AcbrcQGgLE1UalrVp2VslbdsuWsd6NlXYya+b7natVTLLtYF4amMggC9u9+PL6mQ0/4lbdrsuFsHIpbhL0VgnLuGPIW+6wNKuK+cj8B4wYYc7EcqR4" ..
    "SjepvAlFAcv7IZBdlPhUXuC9Uw1FhXxTAAGO49qgIC2svsfjg9gTvHT982sTbu9E4kdNAqq9MIveE+NsHxUQPFvQwJuTODs8dlTheAq7DIf6yedkWdSWM5PI" ..
    "e8UmQyIn3zR/Xve9XJF+5W3ReL/uf3V5vHl8ddK/QJOkVkBJ+zhScDTvgu5mvKsEot/le1hLW0NIhyg5Bk4dUcB58lsHG8aBmOoFxr/jpgWNvx7/8eJr1KQN" ..
    "XKmi/rAZeUOej8zt43q6OPeJ1/PiZyjuHIwBpShTocJ5utSmnCKj9f+8F9wSbJU/FtZVYPB1+V1BGbQ4mh2elu9m3NWFZTeDUoqBGB/tM3ZI7WmZmFr1LIKl" ..
    "2odb9WZd1xCyjuaORqLoX71Ugqi6MOtFcHcsy+ynZqdVjGOI40v7MRdKupibD8FjAVJexACAd1vIQS3jud0zJF2duuK7MWQ66OTiVKckj8V/+bfQKX41Hs7y" ..
    "WlBFyUDJZvm+3eFZOEAKbHh0B6xO+U0X/BrEKXG4Dw8SxWsABcz8rPSEWFh4BdKAmPnaLdyqUvCm//QRk8VS6ngqgGzxiGZJUbjhB7eY4u/Rklld9xCfkpyt" ..
    "xFPBqUS71OjYuwmiy31s9ZRaQiE1SNcuB01K5QhB74q9zzTtsS8FnxKWcgz0GGqSd05b/L9H49iA669A0lyupvPphIhuBFmVAFlbvgl+Sk6wqw1r9RxRdvOk" ..
    "iFTi3aKtYVGa1vpzbs5OfzFl74LbnLPD8fqawaBL4EYdyjjx4gXHP10A9Oz8auWCHGTFW5JfJ/LRJNHnPz1XDG00dy8jbH9orec8isG1YfKJLyGkcKv+M9Hp" ..
    "PiofpgxODAhZypZVgUNmkoeTA8UrHbXLIozu9dQsw7RxZ4P4GjNYj+U1DhZXq8NalwG9+o+NebD9jX3HU/DhR3qZBU4xj0tiukfG+vqGpFAMBwSui6bX0y8Z" ..
    "5211aXpevY+xSuyhuuiqkKog5Dvz+/oB7HNp4H2kQk921oG4bDzpPy/RqEqabP21DMrpMBGptwc4wJB7raDChMpVcD/1w4LsIwUDrFJZ40l/9+mSxNSg0RTb" ..
    "aIAy9Qur8z6tIxM32o/i+myCvHKyelJYiTwMwLjQq9ad5G1ZII/bidMCvYOt7agEFU3G8YrpB1h2UOFIs27V0AnPh3wWktiLSn9uy0rYHhoPc/gk3pAx4ueh" ..
    "2uG7pTvW/wJiM1WvsGIaNDOkVRkdeC5dGsPyMshvgfwqRXvEUu/sd1yB8OxGe471QGgyAWeECjMpl1MQAngXyNxDmZ7EeoYvDGRjJNgLcqfYjEKCqSpNcJ7J" ..
    "0cCrFzk+z+BdYNqnKuBA+2l7ZADLIiO1/J4Ep9YSNgxq4ay4Hs+uCmJjA6JwtQ9HlezAgLzk5W2lvaFNcCwjdGWortfMeIHUgMwVjBX6VxgzSsW4KJa7j0BW" ..
    "1OX0k/JZiriyeq54ek/ZdsBJjJvX0O05OsYFloZZy9w4K9X7fJHsVLA7FjyW6c6Em0IjBWkyYeeeTz+RrjHSbY8RkaqD1S5GeUl4WlkOEIBAyfHggXf6yxF7" ..
    "mQhU0qmLq6RMGgBp0m8t4SEt6UlqxQYpKPY/S/2Rc8XObB2Y8qZDx7vTx2BwCRV3cEPgwKeHDSLBwCwtHDUYEtMZhYR6Z7HRokJSEciiEpunQPdGMIRUTnfI" ..
    "5yE4UF+hAAtK8RQ3kuq5YjKMMe1TFuHncVfEwTZ3B1x8zdCGtab7Aq7LaHcB+PC55w4P8i3OAMRSZPUfONdQZv1IfR45I/8cc1mvSKIS9CuS1AC8Y4ntgrdc" ..
    "oLKJRSxTuz5+/vIO7dBpGrFTaTOo+1/j/7O1xDw+dL7SKR7sM+4r8eh/wJ5dzJZvJtmV3T7A31/jPaP4x6SoZfb55+gVg52kMJqDJZWJ21F8ZZERLI7FTccb" ..
    "k9/KV+AT+EAhhtlWVwI+0t+nhHMjUgd/KbZhTsz7/QlY+FmVRgGwAAAHvRy7xaPNM+ctQ/NtrMD0df1D0WhnJxs6th2Mv+O7qfyoc5E9yPe2MyIGHRdEzCQx" ..
    "vwHJSiae5yoiZGKB+AWwux2AbDsEefnttSMVhZJflXP8BxYd7SsGOkHp4LieMSQ0YpWFScfayPBe+w+6L6zv0FJXFENJqhlY6iyr59hszRLWgmTZgkrqyWso" ..
    "MPijKCxAUmttDSY0wyW/ln8teE8Qvtbbt4XJmFTOqVLpTrXo9H73FM4yxxKrcKmAWswDQZ+dAX+n+jpetYbHs16ZMs8mma3V0yRgTo+MYYvxmgCX3+Q47TGe" ..
    "dlCAi5e6uGZALr3tJLdEYXaPOgh+Bk4sNF5YsHK6nJGz1Fe9oDNwXFoZ+mq4Juf7LRh7xcE2AhXmx37unGPzrFbQ3KC++ccx/ljsWDm2FY/fJ0ZovTuuTpRd" ..
    "NbMH4Y4mfVZOD98WuGL35xh8mPYSwccqNboi6OjIb5+hidhsf8TKe43/sqpWOnZUpZBrQ5gzb7jAji0A092ZSeD/R94YP3ELbOpshzme4EpqmBb92SNXp6ER" ..
    "27YbKJ6eGLtQ1Zph27RS5kOrDgjCsaXDjDAC6ylfH6dIjRIa73Q8uw2ro30tZP2sU7QzBpTWYVduV+i2c/UOnVuCKjNMwo51z7J6257JLjH0D/8S6U86E7JY" ..
    "SXEGaqNBYkYoEH7C4ITlumGEImZ7OdN+/IPA4BDcIoswW29UbmlcjxqqMlbv8M/wLpdzo9xL3VpcieflT1cYyMGsbXDkti8NMPxDHvtfwT4Zz+ekqqwYK3jQ" ..
    "+pUlKesmmifUcavpNWvHOxbtMSp1jOcJT81McgZsdFoi4j6y14LCGCJKuZ1CQ4ZnTSG1X+8fWMvNHHw8ahyo4Nj0hBMwEPDrvEMmDqfAFfF/1i8KsEPF0e/u" ..
    "ysVESnynYhr4feOUFicb7xKKThsXIgWfVTzB/d2RzAwKE6bMfKOfdAtfEr/dbmMdokgQetw/Cn7HweF1irzDu38xq07244sgW3J2PfXgd0p7pyDtlHnItGxW" ..
    "9gAPUnYV0YUHPYNFTuAMvgWwS7v5VX1thidgcR/Q/aURJtR9P4h6WBh+ApKQHz1Zm5nRD8dlDOi+b2OLLmWphcHMC9Zz8Ura4BTSuy+c7edDrmC7LzCUyQ2r" ..
    "kESDfNo4H1WyFXcTSw0n3JLxFRGEUz6ok5L7iZGpeI2MfOA95Kb+8Ct6xs2RCGMvzm7rpHWvcIb6FGbxLBWQO7fE3IvVDk+yzVJP+iBYcH+vp6rRFJJrOJmg" ..
    "A05YwmUM3wqKY6A3iMGbr+fO2Z/ONXGJXwHSImBJFcqWxKo0el2/2+Xp8QlUCyqTgmf8v+ZTk6lGW4h9ZqbeypmiSvhbHEoT85MTZ/WNvQxVmNoK5E1f2/q3" ..
    "TUOgg81IqDfBaB68mNmK+U95eF1kdsyT1IUnR+1Otm3CZ+reLPBNyqlg0XYjtGJjWefH/dXEzKA8yT0R/K0XXG3FisX7Yy0ZX/5TMI9X8j3ttDFMqTu4IHTU" ..
    "brS2id2XTYlQpU6BngchpUM7Du7Ay3OCuAGXMqmFOOOlFEMjz+UITv5rTarUoI/a1Dhoxw+zgbLop8n7smQCRg8xqeU7mAaZZyHJaicAT+ktDMyzbnWxmC7y" ..
    "GAUjAs1y0zlt0iDgm6e/NhdUmA52VDaJIFQBjWDP6AjCuzEgPduy3GRRvXyZ2cl3OPMnzm0/wxdy8aADVanXr0WIpsEghOH3sSoCdHNouZD/HyYcJQ+6kGCA" ..
    "316r7tgnoSw1fgWEzUjFqie0Xoso/AyqRqtYCJ0pEvrjdLjrJBMGJsX4+kIZ4kUXQwAubjA677FqKDgiqKOOR/sJz2T0338qR1Nun6uR6Z5tqygo8e657yDW" ..
    "j+uO1yMtBsLmMerB4l5BBcnyBiHj25+7ObDmVu+jL6TkHcEZKwFA58+BvNOe//GaOdbpiRyCQyPwkYnSLtLtdhUmzzdXGYwTAIP4q1WpB+WZZXAhlGhJmeEN" ..
    "yrENzNo1+XPmkvV3lbBQNB0812Es0cBzHEl2+aZMdKiIJK5AEzX/W2+ciThNyx90spWYBoWd3mLr76sq7as7w6oFQtSmhcFLPdNphnpydXPh49JYef66iL4E" ..
    "hLIg8vqdX9MAZgFm2WDr1lmbkq2wJXH/g6oX9+8Dt8i8fxwbPqLMLtmDFZmPf9cYoYusflYRm50x/1G9TDK96TVnlIc16qhWI/do0nrTXL2RHU4vOVRSeWV+" ..
    "pyHO+k5uG8AdPsqYiFRuxqLDM6HN7IwJ8n8bffZkpg9BxWPLj1V1tT38gnTQywwG5R/eFrSqRCbcb0DeTWfPxEYw1qMd5w7SUdDai0YARdBroLiMrQBGww5A" ..
    "U12qC9mdSCVLgW5qmPKgzmvV9fHu57FOuRkR1ktbZPVcYoLzj7pUG55OPR4HUmG9TNWcrVz1A+A31vZ7ucsw1SfcqyJdyMY2Sbkfze5LGVyY0D6O1Cj6EZUv" ..
    "vPkgSc5+rpyob3ei90t1CJ9Zs7PmbE77wgJuB5clbbHc4eCnBYDwK54qmYLlEUpY7t4GaiQXkVW27cqOKJ1MwhCvoyMKGPX10NVFLEZd9TAJ8P7Mlqv4W/wE" ..
    "dte4QH48EwXMmimw+uq6+Zx+Ccot8QyErD7y8xAcIa5WsqIxbgUOguOGrFna3aDeOPdUsEiMinavZFk+at66p/COzRWqZXGEqGd6i5bdj0NacAvYXeaGva9e" ..
    "dRhU76zR2JgPgfmYqXGGEl/pD5v5oDqJTjha/hJG6gzwpxXDucxvFvJxPjEiLtPOWr5mN26+dvtSwkgbVngkN0gRnF4IATJezJ/37fvSBCqk+OfutSJ/vI7i" ..
    "e3HjrDmaoMpI5j+9xVhnDy73yUwTkf5DE+sIISUciWlDJr1IW0yTqdb/stlXr4Ama4rlbI0q/L7Uc+Ih/1gKFIKgV9uKQkV8ETRiJ9BzhwUNf3+v+i8U4t75" ..
    "jx79cr+2FCaLUJkYSPD6sJrH1MLBmZpb9FZ3O+8pELYCfF5bK4zbCs9MUmxrvtVdv9yr8QmOPqnmzIGXfgN9gIRy2XEkPfCa+EUtolboDip4XdrflQvuIPZI" ..
    "yejnPkNG72yM0vSmn0m8yXy/D4p/3p/9L2NxLml5iyPImJTDJzrwrsj+YDHu+nZWZ3ucSFNTSiGgt4iSCA69QJyX+6rGVC25SBqgEO7vVwD5Hrphf/eASoEk" ..
    "G/M5d+Kazrvzb0Ff8LhXjFLe/FcBpru1Z/q5X6Eahjrp26ZQv2TT3lyOvhfSJt6Q0wv/ych2rCsmdAaFRyYh2WlhkMPhR4S0LlQn7w5PEt3nh2129SBjn9RB" ..
    "apxGRLxKT9tZMh77CH8XvngpEn49SxCdAHfEiQdNfxRcHf5xIxD95g4smlmqzqbzy0wC1fRq3Ex908nY3tnSZkAXQv/iNwUoaGLlMhMPFkEQ4n9Kk5d2BjYv" ..
    "rKlg2WF0ZFezTcTAFPJjWQWVzzfZaBEPMy3BTKjPRwT9gmEAy21oOJ9XToQGPZGSbRLE5PDgTh97gZZoQVi/zKBKYgHO3l6tnsGXNCesoFL/7MHyTT0tImEI" ..
    "XO0W7Nx86ZefgHYY8mcoevbuRVFIBgohDkXXDfPnrkLFHELOCgyO8aRsHqC9WwkaGWCJbH44qBJrpFF0wZ15OdAt1oNbNejua3QQ5DBKQwfJMCG9lf9ruQN4" ..
    "Lr8L1slbRLzgGa12uzcLKUK+wzyHrRADziZTbMr59zHy32cMyCKuEEVVvMDQMQpUWBKL9fSFrkIrxO+nW/LKJ4YAQz3bMrTDQ/YuRZOWNLB1X3vLfFLoE/MP" ..
    "Vq6gZG03eqGt2dcs6dGEBd5IVZZGfSMF/TlRgwEKvzEmRooyZLY8X646NkzRqLfNv/1ordeUIrh6lAJeB4CdzHKN0XXGL4fCgiMs8Y97dnjWaMlqnysFSs9j" ..
    "H+D+VwM0imuFBrZLRU687dV8csFn6Oebo38mvjqhCe/iTLJyEzEuJuD9ONJSbXfNDJ8ABciznRrTVbsfvPKfw0pw4GsOAAO2O79or45CnV1I+4pJxNkdczdR" ..
    "1RJLyjhpQuLqKdl/jnl9poDXpiKymBD6IRY7rsAN4U64MCAlmTH6xqZpYqWx8IzZal8nTZ1Ah8ulvgTzkMj2lbn31F5Q/LSXXp19zwPi1ASijc0njXkDm4cX" ..
    "w/IDXg/xeC23CfXc3QN3z3n4caAL/b9OiXc151ng77lcOtrmppanc848ULfzazHGDF1r83GwAI2QMvVRukLrLs5qyGVj4LCMlidHrX9D59xK9HIVQfOkwtDz" ..
    "11ock8KupL/n7XwG4HOpFWzvX33EuN/1ZEaa5FnL4lDJPiV9Vw8XYsv6VMM0jf9+z436itCSzDn/nqqMYycnyWpfi3c3MUDHmJohDe8Jt4CbegB8PhVtlOg/" ..
    "z7fdsJLwfua9p3xlqSFbwvM+7HWYiRxSGUDHCqECGW4NqIMUUS7Kld/vz2IffTkoathRtkuMiyh0bbWYSMQvZ3rkOQhLEY7K/PsCgWkAuslBiSheLx3GaVF2" ..
    "xkTLAQEdcDdgpWm8L1chTKsrFrI3Z8xt0zz5RPJCUmufMZD3T0LXWFnKyGchIFg3GjPrm5EFNBYmcy8VMWygBWcAg8AA/KXL+ln5VuIS51pvLrA3WGhLWZ6i" ..
    "fuCfU9NxJ/0VyHQWgJ/5cTfDtWeTDA3Wo/KUTmD5pVEjhqZs+IpV60dcaXsACMCDrpPn9r7L1p0CAP3EcJeo8RVw94guAEONuO9gHIH7yWDsbQDwmk0sED+T" ..
    "V7NaWoC6ZJe6D5eosrkD53t7R/BXqNrQH2I+MF1L5lDtf+FPXeVgRbo0BUMHKrVVybMojLDcHQfunvJiObj2pHT4y6Yo2OMkXStmyxHWI6ZGFbmW9gjT6WFU" ..
    "H01raHdWE2xppnjQv0KyNXL35sviuyBEpBXU5UHFZ3HXVbBiXTbjgqitzOmPCZyNdlj9Fk+b3VwCM4y6Ew00ROJw5QmRrvUIu/K37eSz3E1JYqOjVpRm4aqp" ..
    "CSal88q44aBARluUNP1blFWF+eJlr/0KzwU/1J28ytmyUc2DXKroKLXUaAJ2o4i1brlTesCkiRve3MwF9Yz7UHOfA118ZEHhIc9eosWwuYHdiydJHHu9uG9t" ..
    "zWhY1tW0CJ3QGVttJQ0Vvuu/Ur/pv1EGoNABIqAvpOXq5e02SIbP/9NBZItNId4Fvw+m99J5mQ9vfLlIFopwZU2LmujzHD1oJCMEroC5bx3sif/cS7p2JEzQ" ..
    "uIvSlt0D91XcGE+uAqaf6eVn+2bsljra5vCWkh5vtO2Y0WINfqqGtcbHKeVMeZoGe/eYjqlRNG4VCc6jwcKbaLg/coCbdpO983kOZ5eu5nXBhkxFGkEaYqWe" ..
    "Q+xs3bDHQOZeZJOT/wzNbXYPfVGbliZ2lsJ+VVgSNmrm1H2C00EglUoITjiml6UgSObkn5SEK+C4lG5Ec14x2zrk8XnhcKjgslA+GO/oPodkJMpE+fShiuAK" ..
    "WLbGl6ixqGw+Hs2TVe6iLFc4sRwMIq5AB39Ww/IUjDLM8apwSZ6avtKnU2DvhqVs23D3KgBo7KmDHTD8yhsAuoJPWudy4wTnJsMbJV7pKRpT+X8enVvEAGAX" ..
    "/upvYYg8prbR0qCcMrIM5H6AM3wByls5FdQ5BVrNyeQGN+ebvKvcwXxYvujE66O9Hda9wgJUSnd2akmf5XCBRoKf1ldJmh2wN1fosgC+L1gfeDKPfa2pOw5E" ..
    "hgR5RYDWcdlK9h4Gg9GEb1l+1nUuPANTwcUA5uNc3R2yJvOuO1ZYuZwjji57LHtQs6rHXQ3KGFn7rfLJOR12Nmwzl3ju519S+bLtvFOCpeS0j3BC0jSP4o2A" ..
    "hYFJErj0zJ/M3Kal5c0fjroCin+fYDrFWvcsDkleoWhLRM8K6RE3XcQtTpgjjC/x5JiVHb0NalYBGzE43wjUJ/FViayKWQqbjHfLDfiqpNGtM8HfafoqjePV" ..
    "vFlDJE2GsYwTtuO3NHhCWh9NSPm3j3ycFMF37739FINwsaH19tXpvQOwUH/AVLbKPHlYFLA3xXVa8ICB3TVim/PgT3EPsNPi8iyUv2TcMEdtP2HIAWedCQyP" ..
    "pFUT78sNWbnFZYZVdr1ZiMuIOsm+Rz7/4LE8EPnpqtt3nfogwqvlUMKJaNXqCahkuoiJeMRm+FFWCjyzxzCARmHBbhs5y0LoHhhTbeBDl8HacWC6c2F5QPZj" ..
    "3qZVKaBUJk30GirUPGEXdqJ5HTey9YdNA3B9f6g1wiHXtHa/rYo+LiKUA4FciAqfE/22RrmfZjnPrzRUrBWoMvDM5pYRNh3L3qVDtdouDa/rYjBNtVpcaFwC" ..
    "mNdbMZwf9PtsSygScOMBcD1Olf/5oZgef+4A23Owqhqt9HYFvnxcftOr3zTQO9o8U1Ge+KXsbPytzPGneP/+86KUYE59lnYx/sfLKP+038MqL4Cj3FA8UPyK" ..
    "FfKiV6zVMVnu1em9F3MvTmKx23bSocI3pQdzmdoRrDnIt96VpzUcnXIEL3DWn4ncLuMO/J5bpKrGYiCCfW22DQOZOqpH3l7lQn4rG6aI71OMfke0drSXk4w4" ..
    "zGdkxddmJPBcYbwyutsOjr2Tw/aTQge6zD3CihNizF59UQpVPVFYrTWPEpvG1PwQ/t53NqocIG6w7BFmWR9CzDhafs+6/PNxHoM/5oFQx/vlSt7CsDkCO1yw" ..
    "x67hCjUdkm9AKHLcVg36ZIMOZRc32GfBcZkuwWdPmpSBGCStSgkL2W++QfXcm/hQZAqyGipDK6763I0AZM45aBHqkaJEFdvs33bWavgFg4pfn5ohGEKSUI5z" ..
    "IJcEZ5jEnNdBTMV4EVZklgQbHn6ZIzoCYBC27AjEdgw4+JYh7YfsHvx2i0uW6FiUsuPC3IyGLQk5qkw/TsN6iQofT0GCZGimuCcSoNENdE3r7qxJDq/XtNFb" ..
    "o8oY9gkclNiGT3ibKgm9yZefnto6lJqiPC/oC2gFHQOTve+/xo6iClZ06ovSIp77cA3kBvL2TXJRu/BidINEAgO+0FW3qi/OQyeg81e7ruWZ7WEp0CXYALb/" ..
    "ZqhcHWdFnPIxp/Ns06j2ZSh4AKluUspDIR28Z3h9OhrL2OsMdIVwJ4ESj9OWsxD9DV7SwiscWE75IEQBa5vnwEWmuuiOIxsH6rH3mLJOC7/H/VBpftFv8oUD" ..
    "z1zI9SUa3tHYbLQQjdJW3tYyySZVR7SSry8hFqiO8/L7IxCVONlxG/E0s4srqFOKV7xm3OIysTikagIczBq4YSQrxXkmX+Mv5SIvWjBEanZchAreUr3VaF6M" ..
    "ibN664v86Czk7liuivjTER6mIuCAT2DF418R7EnuNvRM7gwHu5dHyyZP7ThaCute9ByUd65NLh3UH0TRnpyjaI8A22xzJebff0va6ULC51h7ZTfYXnLV0rF0" ..
    "52zDCPMWX3YFkaRrXG3A8b9yZSgtMvhdecW/gDXDl1/9U7Fvu6vbwXxcF7qoPA5bknHN/dCOKC8wi6O9kfB1hsmTtttXRS92m8RyzfgxXt8WIW1l/ZNWa8pz" ..
    "gSn/sp1x9aMug5FOWvqkklbI6RnWUVDvFbv//uqn4JWDon+S+rG0jqhFPn+52ZSl5qrKkAcsX84ZhL01U05+/tZDn28TctutYMly575+pde2v1q7CI5O+gMM" ..
    "T5kLDhzFW156IWxPiP16f8/0E7yjvdyEwIlJ3qXp/+YU9o+SI91ojrZcIM7FU4SGUlW1hBIgKzDNm9+/hyaAP1dVfv2psWmau4u9W8NxfHrvIeuc918+j6aF" ..
    "FEASBwF9IdagDw9bo9LQ+eqUWMGB8zcb1KM2MDci6dGjJCVEMGspmLH4gKF1mJwXKRaWOFjlrn17IMIfmx+lGsmSZb6ZxcCudWcbP2ipd1YohfHIuxLvrDLa" ..
    "mPOnVuy4xXD77YM2N+phWd9b7oJZDW/4m1eVsWXlKKf8HDPFqnhJVADPq4ws+PaMC3HUlBzSUPxg4gqGdZJN/RB25kwhVgaBP7Bq+5w/f2O7f07nmqtPV5G9" ..
    "iyrOy6gRO9gfnVTCLhDKACg06EivMo3td4pU03kQatmhlrD6Vilc9qG7NCrPRwfDV0LiRlb38PlQmEEl24XmXoV09X6K1tQViLiX+iWX10tiecVjuFcvgQYH" ..
    "N3Dh9PTPPV+ewWid/8ChOWzdveBJy1plbcK8m+ScZ4CoTS/O2JRfIHiKE/431qfeA4a0236o6Nr/cRXCWIjvvM/kD77Doi3zYlv4hJCf1l4RFBMT5d8H3EJB" ..
    "US9/FtGOmCY04oKDTlatZJypPYFJO6xQE2+QdotVMT0Y4ADe4C9vQs2zG/P6dRaIuFCW7xsZFQiyGt8/k5yRcOyzeB7CTkKaVFcFHrNgCc8QjCpNIMl8jkBh" ..
    "MqMwO58NVUmJNgI36t1sYz3P64011ZVhgW9G9ZsW42aQXL4unNi6hq4Gn5G9vxudCUy2pNVl0342cuGIGGPmbajYbw9BsmnQvIwh4FzDJlOJvuZ5jfx8fXqy" ..
    "dHu1MUOHRZzHkcj9JbLOoLrQsA2f/5T15SL7z+82RSjQeHPPmQJ19jRlWx0W5nFWAIB3GbUF90vbJ9O+4ufwy5r0+vf3OgUNRmJsgjqkhjiYXtWBoMi343J5" ..
    "r/c7i87bZQkEM3A3dRI6KXJeOLc/mYeFXOYPinBjTVT93Ph3HNw4ADRiru0mPpyxvivp5oWOMpf+um2rqxOz3jalLnTPl37vye6KH359Rfp4EAsG0UgGT+Cp" ..
    "Dxc0WXmmsfn82ctO6GHGkASstdrttZOsHswJ4mZiCx9GDpI8L7AfiODogLP2ytw487S9d2l6z5hdqkQLBTk+q3IYcoJ5aeWZKlnJ35vFkw4bKj+qvsizqMzv" ..
    "RdgRfsBqnuKstl3WEu0meCfB8/QeP5rbFj4BkXo+p1BEpZfKHKA/4kJdLi/foMTswyZYR7fI64f+MWXBDNrN6s537pYNrZIOKdVlOrUlXVTVaYOJ+EfXXVmY" ..
    "6oNzvNhF3rUUSD7kk0LnWdV0okn3uem9g+EeFQWEjRSAEF5XR03v0DRrnVoumu10E2v1MT43f2SLmHAZ1vKXOnK3ZQLDV48yjfdwJGPn9QdaXkWvmODEXNha" ..
    "CnJeIMiWKU86QaY6Hl2HvBpOA9V6Su5yEX6pIdvJGxuTQrd0mUzrZzLl24Pak03k5MTwXE7LOtbH6LxfOFZW7+9L+kiAax5yTRTGZkG6B8jL63bixMH9vBI9" ..
    "Ihajz8yFEs9KkL92YhrrgB2hr0+x5jCQPSk8OxTv0sdV1Z6vv8VzNcJMglv4ut6CT4dp8ReqPqna1SWA9/UuLEa3yjER3gkLTxSNz8JfTZuZ69tA42ZsQfqj" ..
    "W0vAsDUO8DckSvZ++yfWgZGAJOsnK5d9H/yC2UzpG+ZbyOJuKZbDx9WDWhKNEGij44nJrpm1ZtctcHZWp2QCC+VyUKz3C2a2sJ2i+JC0D69yF7L4lzA9ssD9" ..
    "U0x1RGAI/lzZIVpP+T2KYDeZHCuIjNIcj/cTjrTm7BEnPyyIInVF+QSsmYDu7Ern+v7Ph9hhD/ESp1xH3ogvmXORjSyYW5DYA/aaWIF/vLftanskZD4fDdJ3" ..
    "GAe955AemyXTh0w+zO86B8kLgvKBPd0Chp55Pxf3VCmZtDCr4YZGv88XX8KZcVg3fI+HXCkRmvMhXHIgKBSoP91XyZxVKo1Fjk2VTb/qlnZtUR1IfukoTo+8" ..
    "wwp4fFtrz4AHd8jPbBc2mpWdWYqzkKlhTC8R1g6muuYS4DeGaeqK2z84JUBr9ZLeHArwhMIfxJeTWJFZP5aIcXT6P5EdAs2kcTWjgsbDJb/GnKCYsaeYvwSh" ..
    "mvd1WPXfX2zLldfVYLOMJWL/YmjNvVthpvos99evS+RTk7y1MMq+JkcLkpmiROLzFrCgjogx/jJDOGRvAVcY2t6eu53GWQfnJkcw2oE7cwbK+wu9Efa/Y7Cb" ..
    "p6I1E6kP+ASJRAW2XcgQLLe3cNRa44QOsxJ53s457oUT6iOIVoWGx1klOmxBF5IG9OgLfu//SZcFgnIiEBEj5MYK2wm4hgfJWAekQekDTTf/EnSPWJQ+xwPc" ..
    "oKqhIMapVcqCDDsQnDS4jQWMq/AdNzo5F0KLM9s+DZBGSgCRhiDVu7UTYjxvI5mp62jE4VPgfBrT0V0lEeUWxOM8p/JnWI34T6Btlx8FROHe+5alulecfcFX" ..
    "Dm7VAKBTiBO/rPBX1iADJrTvUmIu6jywtN02ED9x+w9/str2VSmIPOuP4IKNYP75ivKJxGaT/Z5QqsyLLVU+s59LJgMSTwV/zsI9w1ukhadQ0PezutG5lkQ2" ..
    "hZs6ro6dANXSQdtCuDu3KDDFK5ct7WjizfURZ61UJ8DuJZq9J5GyL8J8E887za0JnLYd4baf/why4Gq04Oez31kliGiQM9cpBAaEV3GzBrllME9H7D79Ilsr" ..
    "tKzo4eQYL+32qw7GQpCgskXw4RoInbMnx7sCiIJ5F/YQrLhXz56pOs9qIxCMkgZad+cO+r40oXsi0Yk7JW1C9WavuRb+1wdnACSXHx8m/Rt99uV8p4KVvPNH" ..
    "mKCMsZ/7uNEhw6bE+XJZFsHt72dMzQvn9Jzf8sDa/90s0aYEM9W7Swb3/QWb/kGeJjhs0OwgGWQHpZG6OQkuaRwZ+zmsM+3PY2mTUJeNQmBKq1uSFcFb9VQw" ..
    "RW5k8z5awa0+Ng4iunHMfNWWIX/HNwta2Kgi+W3ER8NCpfBPkhiwDqg8/Cd+KlSxkLf9/1jULF3IEUnpNeKlbuud2s2L+YysOtxLK3Mvlt6FqfV1GUtzC6ja" ..
    "NxWVPoEzv9nAdL3yU9kblU7wv+6Q0Z/Q7I+VmmmnbyKPAadMOVe4jF+ZZTYNkKEtVEAGQKdt/oUc+WKZYuThxpS2XlaY+YqG3XDi5v8lGik+IyHNOcxYPF5L" ..
    "XiTHniTcJYgLhMV7rGC9J6N9FdgWUrCmK7Op7HFoNS/xiFERRg62Bso/pmtfGrMnBMYniuy3jeEVR9SGOr0JuyOZeYtv77zQs0sk1Qj5rYeHtYRd7FdFKntH" ..
    "SurNXxuhy79osUGL6y4w9CXxJrferx8Zb1nLtaE3AF4ViszmxlXRgBh7MG08kccD4Of8r8370rVAm0YN73ayQayxHAqCGDvlbPWYnPQjgRpCI+IX1gaVtPk/" ..
    "SwXkIcdDyY7+Whz+Oh+Ri37FmCB/YVFRoViVgSRMgVFeIcACLxRSo5ebwaxjO1W++gzlIggcc6kr+cFPAX7ir8Nj1aW7H+IjQkyPyLbE9fEvI6WTiPpPdl1T" ..
    "Kg/wDgff71uAougQsf/Lve/YKXAKL55fNPQu2e3rWXzrgET2/jA1On6hAg0VMO8xCpyVcIPYdOPzbkNhJDxkl9mpdBWV+fH6kFfxkNnIldH3AI40lMigeKGr" ..
    "WfQa4pK6sN5AiaeRvbNEVllvESCxF65f91qVinGORi1aT0aThNnm71HGUYgailIUFPoOG+BeUUHIcJzOzkpMQrRacksBWcC495uGmJRJQTCRGEAX93r+z4gG" ..
    "nrZbk3SEJ0Jbidp5+z9fveX1YBIUwgypggMZvLAAVK7irnnL+ulqn0husgHnmp9lfJJCm0Nk5BiRxniLHcvehJdWSONqvn/YSOOj0N5qUkOghIkMMvwnVoiq" ..
    "pnu3J9lN7Xj2vfA6ORkKnJHtlPtxJEqtcI/ZoA5bF6SbfFwWhR00FXhy4mwXg3ErsM64QmOsu7IGNlpRmprpu4VLPW03AJl6R35oB/DTZsJ08ZQ9wC1T5nx5" ..
    "bFbvQiiQL4PtopfD5cBZo4OENud0fdB4Rx51N+FUpF28V0JyBEvIUkeN7q8ILi++H2BNZ0QQQz7CBZNWSzc+jKND62l+WseM4cTv8x8/Vo7exchsQKce1UTp" ..
    "eI6t1FGD7teMYuVLiVLTz8qX7vdeWidk+2NX7MSK1EuKcgPdTGPizoXxPv66kc6Ttd+bnrT9EbrzU3XHOPRMUkoWrxrX8tBkiGVLyO7fjWij0rLCV9gdePhH" ..
    "nmUKCxnMJdnk+P878E4gfAvZ802j2ZplwyyEDZkFZr1oxB96jexac2n9dwkW3cdcV2WVkmqsrWl2wCTo6/t7MQqxkM1FYLA+niViD1m2vXv89Es/m8SfMN5N" ..
    "7lfTsIdihhirPhHchuSbsysYlW4NXrK+evRPBLSlgSRr6MgGI2JpVo5p4JK428m+Sk+XV/XfUlBvqS/Upuz86oNWy94PkEns3hxxmgvnwNLnrvvslOtPbnVG" ..
    "+CqPwryV5nkcwC7zccBd5FpzRbIqrDNt1dEwScdAzZoUsCPhyrok7h+WjL3Xny4NPw6vfKo04rF0eJPs9ltgXvtcmuBfxEVz5yJuhfK8D/qVv5wRnsMSFUIi" ..
    "4hTbiJZbFcj+EuKl6Wp9bsf7HCKVDPOtofzBIKMF5I83dAKhGy0T6y2sInktXPbCQEqXwWprxDpcjjPHYQ4tZ1+0sXMfmyz8iXPlwE2pXbOpwHqJocrVQeLd" ..
    "xgDTlDhh8/54Ec1lsXC5sXz2+3t0lIVkiBPWhxlJ1T5B5hQ6GOjm7dPatrMTCupWKoh19mvQzdeVlcfS6G5mHksskwB/tgVQSGfSx7S9t7K19VIEbN/Mz/7o" ..
    "t96tah5fogOhwZw71ELONNOqEaNKvyYwTHxFsYw4TOUD1iGm7hjbsCT1LCseJVUi3VOkbTuq0Cgew90kXiMt3Pfn72vgedQHGnsObf4hef5gnhcfks8LdH/f" ..
    "Hz/xve7vKrRuk0VCeiNl1eIgWHHMwx2I0ndAzQ/3KcY168KKJm9Cfxe46+XZetW3HGAQLu6wHB4pT90PEc4mTf33E1HeX7fBqpE88y9c+YbXAaoyTb8xRBb1" ..
    "1ZVHWLezRCelB94ks/y64JyasabqPNq1iGu16p/6Pxr9EaXFgyrIyKixx4H5D8stUmdWV4BjJQ5OXd3QoJxUZUvTA8RaFqKehBuPwFfshtCnxMpIqRWxGY0r" ..
    "52IJgup9WbWAwxHDVt1+7CXgqksyqd4mivpSi1T8kbce2O+4T+/Js/uhTUf3c5xX2PDVMtL5LMDi5tL7K/lE6qeJWg4XrAuhvzNX2tO3sfLV5aqpoHJIaNEW" ..
    "0ub6X6BAq7K/Y0deqTvIVAGsQABr735iJJT7xWjTItqkqxE6tOUi0ZDGxFSLusIei+/xxgQSB2MdKgcNIQBObrFE677/GuusBo1NwVOAgorLzyJhKEP0cHhc" ..
    "TV4mx/ZgyeifT96quexbZGoyTLuvMyt7M28dAbgPeXk26FZhctc1bSUpDVbPfdQGjqpLSrolY1YpEh9pnSss8wFqCQVLTEfk7nKqarc4ct51MYaqL1TuMONb" ..
    "5a/Ny7snvTPXoOHj0lE3eG/OzplIcqDtNE82FmrFvrpz+OGd/dM23t/lHEfn74efLF/tIhToap4YZnQifoatM91XJnPB9vkN4VYfFcWytUOiJFca+29Y8X/5" ..
    "eTvmDL+tGZIoyd8+iGlvi9vFBhgIbl/ZE+AWmtkcmvneCzcM8NPJapZW0CT3uM96unzrvu9eY7+f9llM90QRs85asbrfNkZzUX1o8jLDpglhYw/F62r7Rg+i" ..
    "RAxRZoF8OctjatBwHoe7hYG/lo0IITHpeFcqMkxiyLmywLCOXSt3Udcas+r7WxbFtNvP/L7luAGXdDVOwUL10ASJDswBEr/YLzOLpVusJuq4gxo9YXs94hiJ" ..
    "Ny4MW6n13TmyOXtQJQfftfCTFJ+79EvcPoWTrcZaCehYcOFADZlDd6N4ZYET6PeuQNMZf677+lm4nicCJvBeOcGM4XYnb3aDMlVvXTfEybHuePVKPprWfyzh" ..
    "6xpLBN5CfJA4DAL8mqDlcJT5HlVcwZDy/Cmz9ENnzFWMhTvu1hkj/s73wUspwqEOyQSdjLd5gDUj2anhCjwzpa3r+2hJUOQKM95J+E7NcMwyzu2420dDCfoA" ..
    "dCXkmTwnYebKe4JfRFsQ9MLiXPDyo0I8oE2E676lq9/HPMZq8UjVKesXExjUyju7g7aboqkZxKbwirfSn5ryGiuK3PqCfLKpTbyA6001Giii7jCm5adQqdrX" ..
    "wiFr2WpRiE1WwQWtKAIrtNIjcQxAOH0DKUwpLBWOLWsAFqK7d3KxTsCtgQOLUHuHbAkte47MAwLNlYqKqXupH5zvWXAYvoWr+UuhOidh6rXXo6mg0X7lY4ya" ..
    "ISaDJH1o70Xwo93zxwRMH01JAZ0VLSiRwyWgin1cU4Pzi+4TfI7AWeB+fTl77HkBmXsrH9/JwfYey77pUVN6GAt1tWTEZPvmbh4SLPrdVxHZ5jY33kndHa4S" ..
    "eTQskC5kguuNA+NCA4/8p/7puOQlTf4DvzfTHh7FANjaKCTU4ug5e1fQMdKRBAoR+NHA8f8vP689moNqdNx1cMMYHqkjpPYYrQX+TMXA1etrAVQ6oGQt4BXA" ..
    "sb6D+wKq5I+wMqJ86Te/22fIkdyv9jz4Q0m3GZqxdfwVxUCrXOFIDj32e0jirbiepbKYP3X4jIaS8rrY+N5ROtcFf//qY2nMAdRGm7dUARAIoRH4hsn6Wz1R" ..
    "2Bk24jNXYDqY2Un2Z5ZW8f+lfToj05gLNlzhOQdBza+Wl1VTN/AjOQwGhbQqoeXb8o6Jl+smpb48xBnEMe41Y1jCxe7KQkmXYmbdVOR2V2XfyW++4n4T44gU" ..
    "JEIzX+cFx1G1DaSDj0A12g7eQgieNs6ctnPOdXv9HEYYO+z7tlqZHdHOlW1TWyTz7KlwC4in9GwtAB34CDBPkeCWET5hBVzWU8S25OIkCpqOuS/0r3PAP9pi" ..
    "nWx8KiRhzf7cFlj98WjdYt5hm0oHz08rjTF9mhUb/Eb8QQCaVzcw0+K6mRI1iskYfu8LQ9Q3KRf+HuNgeHwmBW1YqyZAduW96asO05A9+seUXJH+LPpJX+WA" ..
    "BDazYjV9mHe4c08i13HZyfTDCLYFEwUm8ZyKwaVclck5Yqk2SKdz60SwZ5SR8/n9h0BNQbjN6SkUDB6SY3oA+XYABuV3PzGo0PMKc7iGJcOZwaVxG3K5GEdx" ..
    "cKe5CFEEdM1tbl07046LFUjU5As0teKeyAPDw2mgfnF2EhoZO9jDIFd2ytAdemk0w5U4MpGNoqiHp7ZCx6YVZ4NcvvVNUtQZRXUNVll/e3w2Sg+Wj4cdbgMd" ..
    "38zcbKh7bbCms5666N7W/Ra3AZIaImwWCCQCcDeL3qmKflN3hbq7+I5xpCyP2c90Xd8PWolBg6kcaaxyFy+cdfMKbxRediALSY1dv7hD4Mp+rAteZkOgm0+c" ..
    "Xa53Vo/U5ZN6uGXmhQA9wL0RGqymYx1Ip70eq4npWXLZwf1VBqLlMTbUzGv75KEOFGpGliHlG1Ab1nB9pbPyZptay1V8/Q9M9bm44nofPI59taUsOTM8IoVQ" ..
    "JJNWLUgL/9+M/ffkb5gtuLZHcbpNGjYDSiP7V25kDJtsG/cjxcsxJUG5p8Ap8FA5sJkUy1Gjk2uswrWwEp+b/dgD/rllKQjcZXtkH8GuFyrSNhexFjp5LXN3" ..
    "eXy2D5otlO/EOLs3QnQEEC3l9rxC6MM0mL40nUUfM9dHSkJYfPIme56tFn24EM7HUm1zA3D2PPqhFqjNI3VB1xW27vURbR6TYC8wzSDFRLSk5X9XonyfvRYC" ..
    "aWruhXvi718Nv3aCibQyVNhg8mfpUql5iMuMF9N7SFTd2WzjTGX85z3vj03QyTH8a8wp2M0yDZbb464P1yGBrma1eiRaeAOX3B9l3dlqTpRsFjdrfjuEmw1f" ..
    "v03WpQMBB0nKrRo45kVNU7QskEIr8v4frFz0QQ3e/WkrFABAvrTYy5Li1QSF89jrw5fGzppQ8uMKeJWqTAKmu5x0D6gVSrKCVHxRp83Q1YpNHtoQMN42uJjv" ..
    "R3X3D5foiIE5P1Cb+xIgXrKXTURWNyU6wEGvHYl25mSNistaRFgu965AUnAwRkndN+UKEW1lXUJzp37lNVC63G8w+pbM7U+QZk8k06CR6C6c9+0XWTleDgwK" ..
    "wJtuz9UGSyP4+resGngDFqVaLub1PGdZ+iARQm3VZ1Vs5xTtMV+QescQ7d00LaTX11WnzpgpCNyDK4MnY31Pwy/IRTS+6ZXB0gJhUv8xBmnBC2F6uVmx3mk6" ..
    "Y1KL2h1hhN1O91lGNozl+yjirXfCrbOnHMcF4UE5AwbVkT9Z5ynjdtri+qVNMDS6Gr6sndg+Q61+U0e+2XHDX1Wj216b01EPfIwdMPqqvjNC5KUW9H2pOZ2S" ..
    "UZ082DfvX6/dZLBEn9PfIl1y/JSeKWv5nzxukIhdi0wsYur1fYSa957SgM6KBUj1nGIo0bw2tIJQVbz/zwPpcGaJYT5UXnh/IiY5N/bSJhK3GdgICpnOdQu9" ..
    "ZUgr7oNteaRbPVQHLeq5IrEprj4O7QBDa5pUfb6vs6W96r2xcobMGdlSx9xIbQWdElxZ6FtzurLd/APlgal4ZfBtpFZ2a7DZ0/dZW4h2OMBxJeBF1rJZxWe7" ..
    "J6pac+oppoA5qR6MN63XxUf1A01dg62neVwfBhnVLMcxMWINILAJ1vWC8qU87xfmnsGebbo14lBmQsfnsnWF0qMfGldxAwg6ykl7woeTcJfFjKRJAddDY5Vr" ..
    "hFHssBq18w9AsObJ7/7wJ8zJkvhkpk93Q7F96SSUD6vPjiknFfau2SRcZH0Sz1OjAiobFahdGMv9hGY3ck4t8NWlgMf7DGCwt4Cpw52/ZZfyfV6WCo9AyKnp" ..
    "RFKx6b8v2+Dtk94z7Uc9BMfXBBJ0YILx/PX9wt7BCXwyGXl16k7BWXjefjQdREF4Odpck8wvAsQOIwOhiUl3yrjIAwenjVKrf5xn0YZjg+lrPX1SOkml7mh9" ..
    "G3ihL2xMY2kOZLNkqR7PtHzx8ZfyUIERAXTpxvRyLOQu1lKv5V9MH5xtUFEXZLww7W/eRnWfuOPEwQ6k54JL3GpDGbdlpF5OeJ7Au+PB+0uA6HFA3ac5fXiY" ..
    "fq7P7O9VESxvnZ/lb/PDcFQFz8kJzidK4E3O7+CxjsxGQH7Aed5j6b2ccpeshy8X+H/xCPSUMuNhelRgTsvLsDRGbSFRrcKrYeEkfv0BiH8AGkFWuDXhsooE" ..
    "k0NIoiDR9WgJqMr5uxcc6jCGNt3JoDk5GDVqUKFIRRsloeqNKdvDwgFpuUozDqJg7uPN48uJ5MtmnUUqb1dLBIt9a3WL/rSuOiBcRY47mggtjUm6IDWMhnWJ" ..
    "bP1jQ4PtSGY1JDcvbN3CEHDbnWsRA+5wKnPkS0GYgjT99orWe97xE+J0dN8rkW8HZWe/Gd/A8Qc1aYm8T3Hg8hF5JTNEQMWZsjkhPItJIwfDIy5cEgejgF4U" ..
    "qqWWgS7lLq7Iwr4uCMOvISljMs/p/eUzGsVpwyybrXI6J+puGrv52Zs4751n6DkISTtEBfBH137ttebUd0kQBqJlRVs4qRGECfcj9eDWlhJevRHFuQiIqTec" ..
    "mCdh8vXysphQ3a1GGXzRdchNsFsAj+WAfvuSGErI3xAI1lRCpdmB6MNP/KvzP3fN5ieEJcJkYgPxczmZZJhCrW/pxtTnIcGAX+FpLiMVDVtrUwLwrkNmoqMn" ..
    "gMD36BdlEZV7nOMbR5Msj1yAWNRrwm8r3jcqMqG11lhoRHCk9HHobP6X2V5nb+s0nMPLZAVYVPXxh/9tw8TtHV9DGea2MweuMto6XSCRrrU40nO7KpDNDeH5" ..
    "wm3nyLMrEn64l7tllIIOQYWpzT8/Y4b+2zUBYgCTCglgKOG+Dj1ewWZbKFM1Vnj6SOg2kTbo4zrVMYosGGUpEzlwWzyijcI5xS8/jsx08qg621lN/6Nf3HM1" ..
    "xiDaGy645sLQ8tysyxoGgDrwdylu79dJXqZqzQkQ1iGVsjEqqsHduZoOrcEFGRNZQslcqY6BuLIowfY/g9LUzPDGSzcS8hN5PreZdPsdGLRCsXx4uDBTfiVJ" ..
    "MDh9ySB/aklF3VdCiGiSzvxZklTty/3MYLHl1wmgttkeAjHHPZqtuuHY4hkeQSD5urB1EZBuf2W0NBmCaTW+xqj1lLEdFOC0dJSGiw4LjbeiQPF0qAZIRfvJ" ..
    "/BBXiQnaCMOIzm1ny+QeFBaE3BH65JcbW6fOlkaWxn7S85hVIf1vqzUsbnCactb3xPssvgjB61f0VWl7rKLlICd/XrKnp06TgP+/2zCv36PdGRF/xJVFl3Su" ..
    "Xi/08yHHiUyxqR6oD7ePfd+R2zCQo6xzKETbfWwS6gWJUQqk0R+nrb9PfV7raqBHNdd6AbxUiHPvkKo9MacRuAueF+/FGproP1Ktua08WeKWO1MH2stwZPIq" ..
    "5k62MgY0XaS0lpdkxw3eI4nmP3MbDxpcjznXW7CNgdwyMjwaXTSO2kO17ceRWM6vDsWcG6T1GrqgnrS/6BAU1z81UPjYQymkZGxAcZtfeL7Lj6BTLoftLjlC" ..
    "DaN2PZnjXneSvZadaXad5qzV2SA0vpqGHBgrLFNL4oyBhKXuT5nd3eVdvPP2Gq5WulS3gyBgbGeQ4zf6uUInVxm+C7su6LujSCYPk4MGT+Bz0wGGKxmk3ADO" ..
    "CTdF/0jFXdKrLg6iTwEOjw2tN6BurK6QEvqsPKIs2Ydf+y96DcfHGxBKbUsnfWmNkSEHMiilv/qtRJxdonApzmBRkh5SpiWO6gqg4atzp/fAj/BS24dkwLM8" ..
    "UXHwAUS2UKL/KWn/P8QWLDMaFUUUByReiEVZiaBNznT1wikzcMg1XJTe3wwuI9xQ4YyIO4h61l0aAOdqo4ZlqG1YnkpVhgDV7sMBs2WHswDJ8Tx8O98eUzC9" ..
    "TEcN3OWgSlFwjdVPek4QYKWV9w5BNppPyoihgu66zM58sMf26N4ONtx/KBvRWzKs1JyHvvIuNNizUkXPGVZx5myY0NXoGDg5b/T5nsffXbV220Pp9vWhDjSy" ..
    "V+LWsjRqaWY8d60jtE4etqXZE9Uumv+IpGL+VgMDJjqptvHzx15+ZOybYb72s7uwN8N3rw32VVdevYkezaHRCfc5tJNHI5E3XG3PCFx+3Lm76yw+X0HlFQjq" ..
    "pwLbBmQrSJj7vv4nL0AFUqpJhN7m50HldnSbQOn0/8BCOtydA6pCgQG2aPb2tGdvDdgf7BziHPbf8VMalfaxnn53KpKIK0ccDduS3dkVZ7O0r/8OiRmPx0LQ" ..
    "ibK6SZNbi2DOAcCJC6cKxc73TqZ4L+p39kuhi+g7dnl2lZxaGIGZUB0TVJI/9zFuAOc/LZYRbqm+EphZg2OrfEB2Bs6YQ76GANRYJB2tIVLl6AltwqPRA501" ..
    "ch39XCs8ei7c8sMzmY71+bdspZQsfi9RTr8zIQioyh4zyFsW2Pc74jJ9Hs2JTqUUzkcd+57lsW/8+1LSI4vAy7fblXsazhgQNK3JemJIj/ZoUhugji1jDJPp" ..
    "gamYCEsZVaQcUWQJNVZxol5Lcu8xpshcr/WFYCxvz3RAI3Ijm0Z1g3bOWQ5pzBIxugo1FuJOabyaACDBXNIp9LfJTwySzPAQmkZ9xQU8l+vEG68678yXPRPG" ..
    "5Db0IYNhatqCBnmhkxb/bDB1lwS6+psCoxFqI7KpG0yquJlNzN6r8QodO5zFaFiiOUs84pNp3pLPV53ouRrCIzvthr/i4pK0YBkZ41R2My0v/XXon2WmxzOu" ..
    "sMqpFJlAq/0nzzvaYK8RLBj8nlK8pQzs+DijGLWFGjF8Lh4+1m6IuWgkTDBr0k+IrcHFFL2mdhYn1/hbZlW9d/SJGqlGMFYIrgsXZgS5AMzrjH8x8JJmf9QU" ..
    "AKvEBuHryp8RP7xsqQBxVzxyP5ZLzGurVTpShdxaqBlr5BFcz1e1oMe9YuOyoDCqAor10VryEaAE72qps7PYFEUwKYh35RIV+xrg8ieOXaEapERLvMXu/ZRF" ..
    "G3MZa/c3gvn9eOMTDWgpf6JuDaGJ8YjHCb0ZAZQYRpE2llG28Nnatom2HOguNhVyLwBZQpEHz+lqL9Na3RlUc+d9fRz6mv3ib47B8Zky68WmqKu1QOhM6smd" ..
    "yjhHtyYCoeHsnswfvSTZM0TLLyHvzxtp8wnKMwVueqfQGfAWQdVjkBaz55w8K+urjndWz3PZdySg6g2s2rTvJbUI60hJUbn89mBmr8UiODa07OMosh1kdFDp" ..
    "EUzJmKoNXBNZwOaaVvgjqyuVZLyv5d7SZAJ8yzbCF0KdLwLZ8AO2taK1CBcay10OTdSrryzKUnDl6vxezUEuTC3oGw754/kBCaFhwClhGAgFGtUmRIHG9yZ6" ..
    "gvvidHr0OEQaNimZXi8tTZDpZsoneO8Ol/6Pb+GYgqJsEr7KZKaoSG5/pzn/0C2wEqPQDfaOXiw93gJT9MIxDXQ6hJEPh30Ylqnk1+CDQQbf9QAYmyjCFob4" ..
    "6Fp/oJq9CBh6W6NTDoQ8HyQyHn2Lj+qgh5viyoLY7DRQfHCtzppHrRtujvfETAUSVW8x6ZrscKth69l184TalNrmpP9H92LXVjgySxSU29k75odpU4upOTSw" ..
    "F5TgEE9CyiNQYImvi2ZE96VUWiXx7RrURIRH7JdHW2sDckwkMH7IOl3Kzpm+qY0ZoKYaa5xKS1PdrfFbeNvW1dI9InETpzzhWWEhkhdBbf4WQWgtCgIT0owt" ..
    "Lh+tTXwDDCSpxuvZiS102OKfM8sC/6WyAVTOax9X+EZ9VMEVp+Qg15Fa/fjr5T294SAq03KioVHeCplBCr9/MPkjsLIQqQER9WaajA0GtFDtocXKmj3TdEQB" ..
    "BFg3tqvngqDXKS5wwX6k4ukd7ovC0Y+drxMBArMRytE9t6WjEtPzw+Iqq8eEZiYXAt2XTKm5kEP4oXPzsGBYDiwu9vCh43yU/eKJ8KW1Q7lKBkgWJtoLTDsY" ..
    "ubmjl7f81rgQmoJAP6hrPxXHEJ0YsNLubOzwCfJ2qwcNlt5H0F67K0yeCd6X267aPwvRv+jgSaiguNXNb+LVutyyZHeMCV+ka1EqyURuytRbvKKeRjxaRHbs" ..
    "5nr4NWSHsoYsM347ZFKQ1T2nDALDTe19/zrv0QXlyMMD2O+dVCkJVb88zCaQrF76+XuujUBX//Jy3sKgsIlUly5suX+BBjbiu+nUt2nSbUJsUb+ki74KohhD" ..
    "A9o7Dfp24dWDxnggCB2a3QvyYHAiDgXdaVMbIrBWvBRt6IG8bScFA+YeI7tkgun2MHKtRklcf6WdxJ9HgZIN5x81zditE/xK0H7bbB1SgIgSOUw5Ocj+OLbu" ..
    "I02F2ChNjWIzwsXl/shcNAYGVL32BtHqyLOSRa12HNU1xFPeaEDqh/Dwa+C0r1aY+ZEIM2dcvxJ+czP60t0Kyn/lgE73IGy3s0bqR2rRsCWG+6lhuCxEHUDM" ..
    "GDgf6G3ofAt2MflEu2kpkiKuBO0dYJF5qR1FK/b6h/hocKfPEG9LxEPBRwf9N5tv1Qy1mFynVhMubBT5nBH2cNbQ8AxaAAC6oDsxwCmeNQ/7WrDcM31tdZ8t" ..
    "cJR+56EhLLA+pp2eI21faeJ+iY6p03UgU914lMvaUDk0orrzC9BvgjBPA+onK61sph3dHhgN1SMfaP+uymLW0wUFb7D4bVZ/g9mm5e+/Fv1NMFYIpVm/B3cm" ..
    "0kXqnaz5d9Uw8lFdgsdQjb2HLrDH9kz8eowgiy+CY3BXzmGi0I6qgLngpYckWqxP0IdccB3anNQh4fseP4xRGhEBERJ7kheH1CQFnMhFqbLUIQx1tY6uJJzf" ..
    "kHYWKb2P0TEYGOfmU0zDkaCooHSwI6FwWEQ4QC5BN9VM3G8/oLKArufGnw7/vsOUZhbqMN/fNqdIe+FrUMYD82xEZJ3Nx+8APtV4IpWMcerF7VawBCypyOBK" ..
    "BCLyGWLzhAHWlweFkQ4dq6NpkQ+GUtBaw+lytvtaSelCp61BCPuOLBLi9jr+iCwkExbcjfE5E7UUUwwNg/8VDhg1zfIIInAwv/uEOtdP6y3FXPKzs6oseNxx" ..
    "nht4+yWbiiOtzcdMbuuENCCI4tileoWK/wvkGbHK6tMEU5jlX0122d4bUyTuN4JGh75+retLtf10yJ8mlcy1+NQjiNZX8XMD95vrM1VYsuEy/ZONVtuteEvk" ..
    "lLRLAAPC+NNdfLFGEpg2he7VYxb+qZ7oQopOvoVZPW+Fug4676V+cJW8D9XHOaxoBDBth/Y38lihK4JA18D6UcdVH4z9aH4ym1skBVnu7NGJD+nwHFvTSvfi" ..
    "DscXNdMe50xFFK/VNL8czEqJt//ZI/U/8DU+N2rA/zKkRqHSQcsGxdTNMDYmklh0OYTWqp35KibujcUpTYVYLPXDhv+6ro4uFTub1oAjzd13dY7zV7/grC1M" ..
    "fiYO1iUfDlajotYg7uOUwdiTdyOFoXux+EAl3ORML0PgBgfa/F+cymhhsz6fvZTErjadAAFFjT4VsW3u5VVZixbR9unPFwBm2wi0ors6HTnR2pwkNqR49uYP" ..
    "F5wjo8gJgCgXl9k92ERX3K12pspxVzNVUYjJF1yIe5KjEKKDbeDncjAQpsRoQbvp/oddgXzM3W+FuRtyMyI77KtypGR/dxS97h6fFiMwo91uIuIIah+b70eG" ..
    "pZKEM8Tl3dFFjssWtoe+2HdAXOcHfwGU0GIQUuU7hYMtS9cJ43Y8/DN8Xl9pndc/R0RyQrCn+U9tuHrvL92Ws0xprH4RrdZEE5Efs/bIK5B0LqqGWZtj8Tsm" ..
    "UlHIinD+w6CJxWvG3k8IBDzt7Gux2jxb0VU+8rtOWwahNJ0KAWxjug905hIbebOUQbH3HdHC7p0i9EXzXQWOfL7HbJOLps+RaoAo3Lt5hFY0WegOFjTPiONS" ..
    "89h+dwbECnRSZ6kRki3HAh2aJF4q1Nc3zX3SHHR9fTiyzjsZm1UWRPhCJzgHU51yoZB36Lt3VZHLY+ijCfazBvpgrY6+cMKBxhqCdjvH/eP/+/Gd1Ulgh0hH" ..
    "yPRYy6HTJ2FaSidKgCWDAMkXvNC4xVCzNvH0UpsQ5gwNSKalu4OE2w1mpvZx4Ilx69qS5uobQyGNHLV4AL4fr2mNmIYChKKifL1+kM6wuVSRjuB3zQGbaJ0t" ..
    "VykZ+f6WPJU6GkKTUhlFin3sHtWyv2EQccm6SilR9SpxKGb5OqiP2ewZBgKHzZnDfejoA6cr6DltNqyUE0YRrFBWPmDLhBHg3g9lTceIcSW9T7JmYbjqJMBD" ..
    "uMC/8CTtTnj7wSapwEFGeCYKc/D2jVxZgogMI15fcvqxq1jYM26Slestw48PMvBxeIwOn51xwuzppXdWDL5mtB8HTbA3n/bDEAh4Ufn95CIQL+tB9UvvyADa" ..
    "BkzvWuJjfAaCE1Zmto7/TP6Ro8VpUZGRWCsysXm0mXC/mo/RFVkakEfxjSfmvSHx/86VK3k/LE2nKTw404elFnSJWSkWshh1fLWXy5tlyxNv51mMgKlYBnSy" ..
    "hxwYLbsM7efnC0xbdoCC73vGONLFs8reIfadIbwFGtAMcG6MEb3fE/pAykp9aTgEjBUwDhmP8E+AXCAYQiRnXyxuW1qd2NkFjU1LNdnT/vw3rfL9uepxoqHT" ..
    "OdURYSFr6StWijIigESjPQragiMiTWL5Ld1tiH5uyiOHGYerqSa8v4MwOSt64pvN/rH++2sEWh7WOjcEIrmy4lv9Mbtk+HPbdYYgSyjinFdILBTAlXg45hCy" ..
    "GwsaqZYhRNrllcOsF4ZW0AFuiumZPHQbE7zH5mBP15tgwsnkNxIjfqbsGx+ja459c0mveHxTsNWGTS3c1j6WbAXHImFY1zos+SxesXXJmBDUITXZC15/Yldf" ..
    "kGZzafgN9240Rcey5g/nlS+p6UF1sIGHkT7PcKxpWScqmmuGFPmk8mLLvw0Y0VyYeL86e8AFL5P9kiU4gzmQogqIdAHQWkr2+CwqBGJlUwubf+b090RC5GzU" ..
    "sEyP/+I/Og3GwYARvWkEr6BI3ZwC3a8GD502qhc0295rOvT+nyI5RI1yLFFIO4xsw1lsu16HZJ8MqgTk+1tp9baPEw5X7t09VPU+Bj40PWseOdZGVqjoKY6g" ..
    "GZIvrCl+Jd9pycsI3a1juE0gc1by4IhdTVKOVv8p1P3oPBy0fErnxgOoAdHqDbEcKN1d+TePkqsZ+yfRjgCxdvulfAu6GQlXfyy0XWAEtyIuuCkVuz3K727G" ..
    "DNhPN5UKjGPSeEPDoRpE+pry1l+WK89r3NrWGx4WEEJrNfo8PfOWQWA41XCtRIDydupgedncGWacTR8Lbis81E7/EzWir4TjH7/VIGhOsUTKYgyh8xlFXsPu" ..
    "M0lgpZ3arLuP6nGzOlFUnqYX30KVx+Sq2L15+WbX9Y0LA9NjHQI4TrTO0H4Vv4a+XyYtSoAYKCppxUCaeWIOPUNnHzvz68YNXdjrZCmhHdw/EBOj4O2aoj3v" ..
    "F6BW36X9ct8NqjS21qSt6MmExq2kD8j2oMsbMniExxD0VWAsL+u6WwpM8uoIbwdhpwR7xS+o87Y9POEqKSRrgYNTKESDCGdKi+w4t1cDhvdoEOClZ7P8QBtT" ..
    "meGezNFPqmGvlzXF+MYbMBYJbOEY4k2shM6EqC6fsR49PUPjMd4xqfg7hqf6t2LEU8bxSW1bqk80KrQeH+8lsk+fWn6g83mMpc0daD7j4rnqYbhk0a1bvkx1" ..
    "B8pYlgaRwz82gvXnvfRc/EJOnCukNjHJYcTkdTYTe1APwPCply2aqf/9fVvqyqy3vYfYF2qJ5aNNBRkaMUK/wlGwOFDYuurHRDfFzzLtGdEbL69I+KRQT1nI" ..
    "hJGr8xwquXUSSLekIeta0ebLMgo2YD70AgCBjhBV4BbMMrdDEDxqJnvRfMHRBSSZZZS5P2ILlcV0S1iuphhv79xrOiWWLkttG9Zqrzz7c2gZ5SoAlX/BGkJT" ..
    "cTM/2RExrHpUQyqScowoGxJMAyy5KGJWYAAB8SBz73SYCuH480fQQjNQoJROoy6uckkl//kqbl9O114ACxqiLueF0zeVqoxzmSgIjgcT0MlIi+/J2oxoYHKB" ..
    "FPA33KvPaSjGPYbZsnH82Dx5N+lczEaqNDJg3daqSqaqqVrxIi9c2rN1k4yMY5k/Qy1Ad7N1z3JOFjX8+MLuRKfnsPugXEYg9MHDO1I77GamAiinD0D4mzu/" ..
    "2JXY6tvP/pdZ0e1vMp2q2P8cZ/ox2xSsaOojkGO6Vt10FzxFsMbuRkqh/0UefrYPt3mOuI2HlAGluQ3jI4RRGsMHRKljjqLyrnkDkyBIGBHHwoGcWC0cgyPL" ..
    "TpjaN2YrTQdC9Jv0jR8gJJCYyJfMIlFAU76RUJqY3TGzKYbLXNyhRluZ6V1fssRpuJv0JQvTuPaVR2j9l1IQcT09HOcGR4TI6Ky0BzihQAZwzWUhE025X5XW" ..
    "NbIcgbhl4WHXyy/yy5GIHxQaYvQexNKVLp1sKgFmaN7b4tMuy2Hw2sslbg/aBMGr0slUwZMG6doQ0hosAZiVIQptNlyZjLDmwEB+SRNDxRsaw2qHYMMAhqdD" ..
    "sOcKjYvEHVmhTIjwvf7UKhwMWgxXJb4HPRzTX0Jbq0XqDErSlvJfRFA2BXo+0pA8j5xP9wmFZOTfPMZWGqtcKWEwduWzsvDhG7xSqlJxfjW//rrdzeukizQs" ..
    "vEfuZFJwls/XVCZqV36Y5+8uhNJSN99Z4wJO3mJQI1HPkuEnrJJScPCsrC7Mhfp/S7VCbplGS6nido8mYegNyCDF3MqAFk2Mhmj6cHkdRjg3EFiWTmxLNp8c" ..
    "qobrPpLT2SDrvcFixubsXOAFVJRrxhY0IcFnwmB4vlb98R0qsMRJEJThbJ2bMkfZTQsLtWLw5z9k9tJZbdqORdne19iCP5zOTtytELyWlZ0UW+5KnMxm9i3G" ..
    "hGX3Doz8Chr/MJlvSqhzojJCl7iiqX3YB7XSdIMHjhjLw/+Va3bn/5r93YFLQGtGNxwH++1Q4pzSl7TuInqhhk/UadDk4nCBtFOHtaxz0OkjwsYhsb+mL4eQ" ..
    "DP/5+aV/Df08pa9qg/YEBGHy9Yoe3NTZa6T3Ojtrnn93e3NU5OyCqobeYgzG6Kbj9GUxUkKA8KVOHuzvv47BpsIFA0t+jqCq2gra0VePHQA9GW9dAb3108W3" ..
    "FnzV8M/Vhq77fDSTFva1Dzgv5dtAP1qMrWpLy7OChGk/DN4Ezo3GA1DiublcGyomF7UwVi65yInmpid0xd3T17G1Vd/+ajm7D41G0UnHB/wJe4SvKUmaZwSa" ..
    "GlouR+6JX8u0qgEVEXs1vdeFhD9yWdxPn4+/L1AT2DEqW5tfNNZ5Iij0X3spcrpVYtpKfSmEFwGLFIkDYdhOFaW5UZVDU2WP4HvPlrA33eFJudUKNxQZ9Kfw" ..
    "IGjQq3iaZEPZBJLxb/nbJmCcxk6qoCEiRAaastzkIYM8uSsX89KjhJM/8kC7lhx7I775WAQWpgDcIvcULqEIOJHAz4z8D2/3Q/nSAEHVacK9WytfHQC8otn9" ..
    "tSMsbJz1JVN4paWWMQn4ZNf/2mqbBouvhuB/gWFDhOWCdk0jSh40Rp3v0e8elDNHRt5JUrJ4r9bg6YvDrizYcIudngH51SUQYyw+KDdOXIA4W6gNaGgKgqeF" ..
    "xqqeXaiCo69O3J6GnzulLRiQTMVFiYUdpuijuYvobVvuJzZbKiecTVgoLT2miHHgNVOnwWrFMz64TylY6FKIdUfwn3O+aXVpcx65N01HO2qjos1q3T0YqkDy" ..
    "Par/gU5RafnvP9MpRJbi8mAFMzmbnJFvqfZd4H9QcqEQQicK6AskKWQzRQ2s0m8i/oaszG3woGOnLUbSNPyNB6acGcm9sHksshcyOpS+T2YQ2NvBIRJJQnYD" ..
    "ajvAHYuf0vAf3rPOF5jD0V+N4hRgBr6T04ssM9POqfwBqJUjx4tKK3ZKBYiA5deil3SvUep6KvTOTiYHMrJMlau6vooS0Knt+EMZ2JW6IHKUqh5ZbE+XiK1J" ..
    "u1GiutU07xqjMoS/Vty0GHgxB/L+RTadddD0H2F3NufyV2XnHrqd3naTaPU1vQHMCbRRT2o3/h/XnIo76nN48nQCaWS6fjb/WZW9d1KT5oKPdJIVhXKrxIXa" ..
    "juarcIzbTjb/EBrzwm1B2ETEmp6sbcAj/Zgd7FlfJ1FCBubqqNgWM1AVlAcnVLjHvZOkg8I2yjrwfBKmW+5pO30hjioPxllWEcmvMX9QstbTsoy9wypXmpkb" ..
    "bb6MOqWmbnE8tVP16dQfWs39Xnz/q89qWlLGaAsr84wNYaTcJ5CAvLBKGz0v+JjX0zdW8DZnrKsf8dpO5PiNVEGolAza7xkwcjHV+UmKbGK/KVE6uZ2Fxg8Q" ..
    "VDu11Y5XXqYWGHUcjQCZBbaZTi97u4Ia9Ob/JXgKiWhi2Yf4P0dtH2FOK1yCKOfpWT1D95VoELTdhNBQyDgV7bQG+WD8RzGx+VCeMqq0Y8Jyuu4GOPGzWxzT" ..
    "w+s7MlYzecLOy1sfF6X3IOvBetfVwqM28EFycUVa4K7tWPxeTqjah8PzX905gi1Cpu5dTq9H0V2RW5U1qQEFCrONKxDa2cs7Wgn4aec7+wbhecPcWqnn0Y0c" ..
    "9G0MjthG88ZaabIP4XYkRpTzOkTGyAm058nG+xio9qglVX4n5lSNDddHobm3sgN0ULYo4Mb2Aimq1WuNkfhNG6CHz6NWPi4HJOTl1JcHTxlhcSAdv2shE+i5" ..
    "kMOFvdwGmXwmsJLUdQbSy/7BXg8Q21S1l6Wvez/HfDo3NGZhWCjRGER9iVcTMfuKuyTlKUjBvBB2PU57Pasl92zpJ+Mw8uBNDkyM4TNyxyD4aQk2r8n5US4B" ..
    "2nfPvCtr0yjwbqqnbLIcwkS3LkRL9rn16kSLUK4+u4+g+eQI+FJ0o6hQ2Gs3wwz7HI/7a0zPQPKY5nXFLrSdvVuyKVw3XoazI2uRBKC70PITQvJNfF7jXQgv" ..
    "w66H0pPT/StX2NZ93aUn3Qw8j8LGhc/4z1LT79boVU9ZYDlMnmJWNRiCtyNOKf2PiUCNWzWSYkbB+eYEWYR8aZgIxduhk/Hf0oymyhtUOMXh3XMdnb9e5UNS" ..
    "UTnD/Ad6RWyvCH+/5J/qf4AEsIF62Cu9Iklh+yYH5tzlIaWABChTTaBoX/zISsIB2ObHE9OCJ7dVb9rbfzMBac0yev74gynIs6aRIC2+Xe/VMPOk05o/+tqb" ..
    "fj2VQXcNsBDdPZCOQa5MdRXvor2CBRBYwcXxXLOvWZfu+nf2uV/4tHfm3Q1ENCvx8xBlbuRfcaQnAb7LQK9E7T7jOktLWoDuoK7QB/KsFBovkuYapXVhGGUq" ..
    "8C2gS1o/iQHggphDGpgazeLfN1mese5OOPY/J4NJ9Y9blzr26SHNPdTsMtihmLj99iZ5JeYSUGBnHnqoKLm2pJFJ12ICUbL5lVipzFpftHLM8PZ7sMOrV8bY" ..
    "piQ1hKN6MJ5qCmwdpdh9zLR1vPabrQYIc+BP008pk0AK4KMlLweOHq0TWRnmg3YRwIS8/HVU/dGktPfjyQB1mOoL5/hI1TeidMbDZCtOR9VudiIC1B2a/d0Z" ..
    "TVSKto061N+sUHY7iQIw8lMAwNe+jYJvd0Oa0OGPOjkaSgLKwD8Yn2bIExIIioZyh/TdZbZsLWL6JSQPj8yHasT44VqBzTdxojZJJa24a7PoKcDz+k0VhqP2" ..
    "b2aItz06n5xXmBmgPWSLD2UAgW9+bXyWSbWaSo93wnwTEi1yUcV7cnlS6B73FhQjcrFl8l/vq9NewACPj0x6WeocRGT2zna6UI+MeQwAZfhGqwBvZ7ElDuwr" ..
    "57wKRgjRTjlq0LH7kNngugVR44lU8Hz/SJM4k5FlgS1Lt+vNBmK4iZU/M6IA2UsjOEY/bB6hOCsQlkxCKz4B00O0VLysPyHDF+9ZCqix4XLwyM8sx/T2Hdgj" ..
    "eqWmv1zngtrJWp63q87vAQfIP3AKPBfR003hX9N4JcOQsFLv/EVQaq721t0jVWb981aMA92Cz54f95BwIEP58CxfDcRbhG+n57+XuTl5i10sx56DWGxBA2B6" ..
    "XN0fru6T8OxUALsJAd+IoNyk6l/tQRJzlq4c90CshEqSZqLJ2JbNxUWLYw1Vg7TFRrzBX0rvuCWjnt5Ycq1r1PRrK6BrGuMh/hM6txPheV28nZeWQ3t1jA5T" ..
    "7CH6Adi44NBLYugQ1H5nlHH8UEGNaKoWYomoAU9uK5RYxeU27khfuJjIZzXjP81jwxV0kzsvXILoFYS6hR+7GP9XRNtoCNokK7Qiccg/QlzoXYtHNjicoLuv" ..
    "G7gXvJwgIp5KGfsHj/vnBj+WB/WUPWOeAPcRgbjs3qh6y8od5cd6RQjEZLRCkw7DqO9jw+KYcLFfo3NtEqv+vAuKA/2PnvIRCcHC1fZ+MK25iLcfRs1065+8" ..
    "q4bfOQQ9pokciqoXJdQwEHQDKY8271JZNHbMwlIz1GtOYTgh0xe6Ou76bvXzxtjchVd/JAuYv5XhWWhPFGI6SAPu9f34B/OI0prsM81uovNJu5HGO9WF8aC3" ..
    "bRMpUtO7KV7mBUexdoVUhTskETpWe7th9H1lanBktpGy3Jez6c//+ci+VL4VQVQ3zDvjxxPZfzAMLm9tar5k1v0fXGByR5C43PscjVmS6xKd6ioDS+AcEx21" ..
    "8I+866bGoJ0NjaNkf1UdnVW8ZJDN1iUgCwALfbwg74NgF4CfMCjOhSq/SESMC5yZrWU823BF3zIxw7iEPhVaP4y19hr6fVxWTA6DtynsIKAmdka8ISa3Y6jt" ..
    "sZbhta+vz1tHC258XErHBGZQ/pQQgDkbYOlJwQP1IkQ91qJ+7fRpIA2KpBmVcznx95UT2gfNUMePNjLbSr92HfNXnX9aGwaIHElCHtCGwHAYmZBCFHCR1084" ..
    "VcnwWkMEJ1PAuaJe6waXQZSZ6o3KyL9aLlo4Kkz9OPAQKHq/MVkms+Hkw/h/4m7wsl2/o4N4Ecr7NXHoflzEua5DiwFkaRhaak76T0eVQHzRLqspKiKypqXB" ..
    "h82FqkKMkeFQfMLOwQAidn/150O47cGjJr0ck7RJHJ/GiTAXEtOnny2O2sBGcJZMgSm7lUH5mbs4jleYs/rpgeWjQ/B0ZSxagAETSIiKezgQ/BsUf21VWUid" ..
    "W1gB4FNdXDjWr3S9fHKSP7ZKuLR7c5t1isqF4fw+GBVqefINGjt+gUTdUgiV8f/jd0VHS2JaBr+MSw3K9TVbFaIjW7UlXco6WPyK7Ztv5nDsPUsNKWXMIbY1" ..
    "f0yr8MkENABnbsUzDF74aENNotLXNISsLAoQGkol146B24yn1gYStYTLnDvRMmNwMiEMWHTS+Y20M7D/pJ/bDItTmiRQSKEWb3+gWqFvH9zHktV2+PHkboVT" ..
    "mnS3aOP2jCi07bz1JnXc+3fn1gFL6QbSfAciNCJeEhbbmxhlKan6mWxxPtjvtFvFFZzSvqucW1sIwjAQYLRL0V7nIpbKVspusHpvi9aN2wJ9p8gJ1PHxNnac" ..
    "k8CbwP31VYFGUduPX80vwOCc+l70qE+NvQ/8BW53X2ByMhjfh9vSFwOzgxMfP8otEZt3IYM4cZlYrjwAHp/4xZ8kR0Ca4uSq4cq7B3Ot5XrJCeUsXlTEvbV7" ..
    "RpmMWcmEyRdWc67FMqcZJa+fsC9fiE0W5Zi4cHr3B23E1gMTT/tuKlHFXmTkQ1Zy4qtA5nZNm8XRfX7IpBKRfGFDerIjchd9QEwBl2r+jU+Gu5VsKNP6s/ne" ..
    "7iCjH+xtAWfBa/S9b0J1NsMpTtTwJu+BsGGsTjf1zEFiXA6MlxdnuHxvhyEUl0Rr8rjGYa6no6nsguqDICxpMUFgs09TdF11gMjhw3nqp7qhLYr4//a0kMQY" ..
    "v+DrH9RKc0dCSZ3jQG0ME/2rZYHFzj6inOoO4dubTXBkOTGXo2fpv8tV/c+/UVuca2J4035a32iW7ratuc8sidJWKhRaHUfYjTVgS5UEXcCeo19PRajNIeb+" ..
    "Lq+fTrm+P/x2AApWw3LKrynAtH+kNJlXPEQdzML96AxZPQUUlB/e3nI+3cUa24Tlx1gyWx3atWajB79Lm+mLL61tC0Sp+CJ6cFS2pO+jvGWRHn7PErSLE+ib" ..
    "aR0F49XP9VxtG8C4wTPYXRKQexsDWIY342xQ5eEbfKCgqR7XBWL+FMnCNDNt+b6SYLmDzTqUZsllTstZZ1qqWJ0eOmcxVGQiV8wUSCY8Ij8wL6kYfjc6f2w6" ..
    "9mONvXrztodlLecyRXOAM+7N5V8d5HJE3Thrs4UmGutNZfWEhBa1Wa4g0RniSyeQNIaqkigNdu0kOsCFemfwFqIyLf+QxVS1DYhCz+aaSRt1LMREjfAmzMlQ" ..
    "jlEGUUx/z+Xb2e/ectR9IxnxuldJwTScZgQ44z8vKUw3qZuvperlyzDPezMMXhVti/iMabMcO6T9hZW1cCGstPNDZdvoi4P6TArplwlf+rT+MsD70+idvwQI" ..
    "Vjfy5624T4w1Y29z9K91WMwcej9T1lxQyuRm6iElKzMhoVh/Lfnfl35A5DU66a+nlqSgOMwSsWlXidp4jALOBVYpKMvru1pMuKD9UVb3Uv7h6sFbhQCuYpvH" ..
    "hWdp046zMUOezFDaQuVC2MDioY7hHUSUm6EwGzbVNEkg8kVWZiHnfoav3Tgn4ERyxIsafYk9QuDtcrs7cbfljGRVRP3MdHCaP9MmGMq5tB1yWDmQmTTl9Zh0" ..
    "z8Jrc75PHGH2VqkcEY96xIQX3+Mh7aN5D0txNNUu95ZirTDj+6eWFy+Y3IzEUAw1zCoYuTBO4nq4JuVAzdwgBB1qJVoVSFFY05ddPWT7nwQmx1MEKenaTNru" ..
    "sWXRY5V0q5ZpBNoSPYzd51CJp/EBDd5HPm+/YgzuASlB68HZwZjIkcGNL2mhJhKnPW8lO/f+AzREUK0/lpHMAeKWsHIZxoTY6sKCbBLwX9C5N+AXsnnLRn+E" ..
    "BmdSQfU15FVMCqTmYY8QBm0yE7+kxO0ErOrdpE/kGrBEGMzqmkiA7KHi+AQNyG5f07/ib19JqMHWOkP3oKeWd6D83tGPUUJc9wXqjl3jF1oiKfWgLuNXbHPi" ..
    "gBqycMfwKW4nEkSfAP/FHg+JQM5K4cj44wUMdLtKsPxxL5pHw0zE+h3pLGXqWmhxyX7KeZXNHDDzORJIQx1mdppjvN/YFC8dVwtE2qdmZwYHXfDUPD3gCCej" ..
    "2a0UJ8H4emvlM7mACj/B0vD+iIar3HSHHSUMrJ3pbGS61mFAeLoMUV+0ZcRb8Cczpke8NPUeYiBWwCnSOs3JHf8ysGCIf1SxZ1zYMLRBcYwAAzAKBHGT4GL3" ..
    "E1w0X1zduOyrqd4LTtrTFy4o0fuTD6lr7DqxAGUGEU4gERSXzFpehr7HjUjnNDy6Bos+pM8f/ZEXsY2uYckBUtry0O2bkjR8St+K6m6bmY+8/xCzCtSdPWfO" ..
    "6wA7DXfYMHwhcmuMlN8c8c61L5NW0CDvSLsTITeZgaFZ2sRYzRkf3saY4+m1zSIN0L01Lo5MG4EV1x8TOpLqD8McYndc4jVqRX6VcpDTZOYzCpt8uBJxd7UE" ..
    "TlfOIugbgpAcHpa+5HC31LzwJeQzA25Z3/eDO0J64/60GI7w0gCwgNvY5LDOxYrPbD1Q+MEuvLlpYydWJsR9mA3XKjepWs6ZrjBzfLymbmLnaYIpOBKY+daz" ..
    "afzPwYKZFR7pEw/vU5euWBDO+gfgLEOyDBA2WVxG4f9pFgS59yOeea9U1a+36UajGkEz5RH1tYP49oDU5CMpDRWw2LTrY6yu1gKPPx4YDs0LUfvsg2QFlzX5" ..
    "dlMt8NzNgf7T07r183L25RkLrlBo2dsdXwzcb+UFO9jFspVSh5YygpyIPwTX9rn9nxtawsv0hT4OfMFI+9EXDviKrFxYyA2B8dz0U6ZiJF/mk4d/r9R0sSeJ" ..
    "odN4Y9oA02OLqx6+6IifNgext2XYStp/ACWb6g3PSkPuiuVbjwN9LZdt4Q/0jDAjGn6Gzqq1LzfKq7cV/v+qZEclxxuyrHZjSRJ9EAEb0pxp9FW5ENKgrWT1" ..
    "8S0iNgKNzIWxJToWgyca7d7vgdzjoJgFPN337ErWQBcMw5Ov6cO1CgkBL/Qlon9zBo48IwFAMtmNcyJyrPTvSkdMoYYEqSY4dy+vRHsNjia7aQ27lxehNKjp" ..
    "UvODjKYR5s5YdEkuEBlsSt2UocjJ22nOXBaO7TMGEZcIJWW8WTKRZMNzpGUTCAZeDQXvRKqn3LWidO+7+iuquJFcLhLlYsCOHnPXnCTJKTdXGzdpImXoRaGh" ..
    "72QCM7AYX5oMwlIuDDoyxOs0/Jza7kprA/hFf4P7tnHxHiEu8KvRdgKFxfopQXtCaDlsxPhvzhTPOjFWjpHlizHDjfXcX9N/rNfozxALEXhvi1qWbZXJIb2b" ..
    "xI/6gImINoRxGrbRfXv7xw2DUjGp5X/NABe9UrYXBI460zQOomGGJvIPGzX29i5pf3E8XNC1J67pdH/zATIAbtqkukfW2yKUAnZPrURxBeBcAmY/M4ax0arP" ..
    "sySCYXfgpjrcEvWj+AiM5xdRHKOYY4Sol8B3SvYQ5dOuJSqH91rL8m5ZswGGC8wemapgr11jccOl4sYbMV6ls5E7z1Vcc1OuM4kb9SHv/Nw0fPGvtX/TxmY8" ..
    "9k7WmxqsnJrb82Y3YEjU1xTJmXZWwsE7kI6yCtGSB0RExGo800RAuLfKWaV5zqou7ANcNVXJiQt9jZO4XNPRy/Ld9z6xbzvxhWKV0n/sZ0dCrEJ/VRoC7Bwr" ..
    "8TtBSljGi3YlzZxrMzuBHiS7gAI6FSLJO3XjyQkqcOyvxo/wzVS+kSeXOKDgg5rjhC4sgP1W+My3OmFlgiAs87ARanTnt0HAN2JzLlK6WMQCS1oVTpndxn6j" ..
    "pGqvviFXiS7ucjTPgdMQdYKIASGGijjICVB/dWfbrTJ/CBWQOqmJg8IZ/QGKrirtG3DPSvyOhWWK6b3C+wY/+7fURM9XIg3WqQidu3pBJI3Cv0/DJhvZwpCo" ..
    "muXXzkAnxVSfVgbds2ts8wPPXLTX7kr0trH/c+YnPTU8I8vmRzLi5RUf7ixyDZx0tlu0UNlEDZjx0TgEBhnBF3EJn99VgLQRFUBWvmeeDTDli0r5fAJMudoV" ..
    "yRwZuSbqcGSCmStfBpPh57xKHACKOJN10x7glBTGNlbA13OTZpy3oiUitvMSyUom4IppzQeWqqduWVzlUd52Uwf85Xi3313+qpwP13GVlIOml5XmwL4NuFe3" ..
    "NC4BLFwHeu68qh4TIrkBYLUJxeKRwsE2ELQOlxXDABVDHW+W9EURcJw3fvwPamTsowqs9aDs3bXgTiU7LSOsiCKgL9gxF87wrzrO1XhED/nlthL6FatwTCHw" ..
    "2D24TvRtJ6v5f/oeZeZbW2IEXtJ2GDv0zLgf35fzMbq9lpcrFclql6o0erHDJQU7UG+Hh6ehqipjU3pttU9PZY4LNe8pzMfH7XpwshJPQ/hOr7cu3pKWNBET" ..
    "S6NpbkwkdUg7wbFoOjuvGyz6fgCQMYRCMl8wbiuKt1Jy4qBeYTi4UUyse5mOZgfiUqGGQiaVFsLWdq+4JGv1EkSyOtDauTx1lTDaw6O3VHOU8bl3wlGqCIAn" ..
    "UXNmA+gJTscJu/BaPToKeKA0AebImUuM4qHS5JTUtdcRRgkRNm1Wy2BJn7EPIjNUZu4zvkJFIqXdUrAyHyl4skmwQwdBwbx4gtAbzzMQGLcV6GM6QzM02kqu" ..
    "YyC7x3hoWjBb8NDxuiw1mn5M3um7G0HvLMo6xdTVSZn8IOfjPziBNvKoEmwAWdSwy7u+hSWXCz0zinRk8c4q7g5LD28puD5pnsQ07Gnd9TZDfPrWoaI3NzjL" ..
    "zrsyUmAqDurx1DBkevVABTYjnk4CIrjqKyy69eLFOxiMjdLiUuwXkQD/juZRqiBCws/H2vhIvXWtJ6eKZab+y2UCF09ndSmGVFqBWA5lvc71RZDydprKhYct" ..
    "QV4CQXLGxrLbQhWittYfJBK9cEtS/fEd05ZG/Y2ugGdWN3d1EoIK5NOnorGtZ5N5b/w7C8zjIozdF+Y5OBCvJR0GeC3q6ZkkkCdXgnvkj6Loi8CK8uZWpCwe" ..
    "IFw54fb5969YswNwL/8aey6H4RBLh893JzDzHbDgDB4aeHSOD293eGC5/KFbhEIW2uRewUr/GT28i5GKLUCKZLQKNtNCXMvqQXiqVromzzke/Pjv5h7iZYrB" ..
    "Iu/+OZ+DWXDG7z/yKU3FLJ7BA83YTnNRtkYS+zR2WoWC2ynNDJwI3BgYj3NbNFynbgwm9vW5Mfrh8fCrvyJ//gymn3k/03sq5VYp2RzrsZ+S6Fef7fCkc0R3" ..
    "nKGsAiakR5bDgYPdgOSmcDRJ1h2k/+TZyJJX+nn9ZyedWnZnh+8P0mw3PT1tHypWAi33WjI2BQhkIdM4+aE1vVixxDTjZNCfzuvYXNKedLdov0oM1As16MeM" ..
    "X+RM+HEXlg/HrVu2ltzMXJaS13fOhxy2alqOHtXbn9cdLQNEKh8dKKAjDax5GWMvPRRf3o9F0Za94ai+65NuS9G3RVsDqPKfVJtnAXoFNxk7Nw0aWa845IEl" ..
    "Zkz8XF5EQ0Ju3BI8sa+83yoMep7+6aw6MdkninZC08+YLxHwJ4MlU2BLGIs+WmAJk5ZFpnFv6qrpM2mBPR9p0EzteuQWyC745sjXFVvB0p80l5ssRlE7LGc+" ..
    "91te5nCbjnT1O8YWdTz8F9gxadVBWfy4iK4xNolR57KvZ+TUpCmIwsVYVqPHKUL29KVKCDEjqneK6ZD+/c9xf8m1xOX9wM7nchdlkq9js7vZveMy5xxCpFJZ" ..
    "jhYYKYR8jJoEbLqzvLKkXLCXpEqf5gCqvbFyhkF8/tk6kJ2OrDO88uAEfbkXtxSMkaLLCI7UO4jfGUboEcczqgElEgwqZL3WGKQl59UWytQfVY1nBygmyarm" ..
    "NHdKJllDsh73ek487eKQUBq3CIhgIkYs4aTvEecBoZWii+vLuyWxsCpenwBME7RRfAw4ASVmSy5xrs2XRdeDSeMAsnUl2O3OhMTvZtDiizjksMu2ZuEYqXHB" ..
    "28YGSsd7vubEHaZ5MfblPPfGkLYd2GTsFspBeJgJ6yNM6RgGBXZ1R+lmjvZkx2nKZ45/5VixqJSv94HvOn/wcGDDbDlAZcfjpLYCjvcKcgypdgY+iu5jeLHq" ..
    "Vrr2eNk5W4NJuGwiRTM/WU+yelzmT679QEO7aaiTnebLlDPIyFmOgXnAiMKVijGUFB9faMFgObDxEPCNBCcBxooCToDaXZeNDqnIBJVt7Fjg/xElEX2OsMRB" ..
    "wC+u1jdhFSI4UzseChonx0z0iWeoV/SWgZ85ZH3qYRZVHwgzCulK3NBSSKUSt2URw/VAcXo3AlmrjqT37JMCbfX64cfD8rE7xBTgdho3V4zIv4soKtkJfOfm" ..
    "ehLwTLcAERuohWoDJ7O3m6P0/x+GvyWl/4R02PAUmHyQQtVXM9LZyGJPl5S4eipqfbuC/yh1+jkXns2o7x7wQG4exarJrJwvi3iBm+4ezE+4tGH6w2vcZ0VW" ..
    "J9k+iv61t7H76mq+ZLqGsEzLhnama6WgLwdP+X5OqJOvQ0uRrbFkwmq8TjIEmeG8cuyuPgyvrcep225RHOqTOP3PHWR9XKJfxpA64a7A0ks8egDZ6yXrenF3" ..
    "RPhjzHIpxOPsFnkSOTvAyODfIYdJMq/f2OvNcrpw4C6bDVIY70p6lpbp46GTWbRbtnnmAt+S6ZA4neA0twUmGfN1jJ2V3lxc1iOWj1xMV0GvyuciJlaax1kp" ..
    "HC0EbnIwK7GzHoIA/iT7YA/IwXRaPF78mmHS+mJZr2cxyFwJeutsKg/Z/gQG/UKBaqhIeMsQk/a1+JOkwabSQyAazUEAUsRTgADPFIFEOAArbSEDuCIBl8Gl" ..
    "Ha5bTv6a6k9n9OIx5mozyY3ur/iSIVrqm/63jLg93pYA9YzYNDIhBZLVIODqtzNj9g74OZko06vdYzs49PUXrjPnYmvC3/GKSJuya+EH7bVjmAVHd8D0Xx5d" ..
    "ITznDT9qZHvqICxOAN4S3dsqU4SvajztLV6CUkcu5E71iHipvIHLY/yDt0TVO5EDkVwHSash2CzKyhrpFrZiVwQzmODbUEQP9GpB9OKvEW6Kpg1XE9m5u0QQ" ..
    "aspFTzelOsFZwxF2r+cGQe00LHr/8bBtIHdlnCNULmGSHXbEbFTW4fIEp6JMXbwozSyjoNZbMavD9PjyWFtBP7eLGxWF1CHxUDiF8eFVTIhTnlu/c1w8Oz7L" ..
    "oEmpFNUh/QZq1ARqt5tapoKCeJ6X5/4ErzF+x1STG7zKUGeIuULhfkPeui5N2tMHqa4ISB8QKy4iTal8rJUgx4LkBaPpfitZpUDXcG4OlvQ0DXfcwYab66mn" ..
    "C0TcVpqArTpWXXgGmH8Wf4PauZyfU+Hu8y8RsLgfsxhXfL+rXRFYloAaHyKeeHuWnXvV9tNUg+LiI/PFFs3ggEUWtLE+2nfo8PcBnWKPpkjxYDmnlGzy6qFN" ..
    "89tLa1pVDz5YfJ9SpuEAGO7DetXGFAd+FuPEp8JZ+QEkwfMVeL7a1B/p0uYCQMVcrbnmUpQPsOpnoACOjs8Sfwk8V41vPVYfsJwvROAiR7MvTPrfgsQ7F8E+" ..
    "Wd19UoIBW6L+dZnaSrXHCkhZXimFMPwwxmQbVkBf1DuKsPpMUQYnKzNsFBVxP+wL0vNFdV56w2SjlfnJoHzu5CK9wmPKopJO4hlgeEJYhWkJ5/ixghPX3qRc" ..
    "VZrqcJ2/RE5BdE0ERzAR2uvNBGfXPnodJaFxxW0bEA7MhICr4vc/eaL1WrDOaFLrC7dw3duIjYqjB1QMlCv4y8oqGogBpgk0mj7CAfu5YOL6ZXDg9hn7r5GP" ..
    "ICOegO+ok0OAyIAedCCy+v91ApK5CBAlweGNs6IA7sXI335NvfByec+ETDg9rtlwJ41+MRMZPOs/wD1YQ7DxIdWk5n8AIp12LzUdoWKmmjJEnnx0UyYorB6l" ..
    "MSokG3+ZgKHGSZcWK5nFlntsW0RTMx3BrdocIDRiT4AjW23mBdy366PknJt21aSWppb3zIhtJ5N8EnLqChARuKrDvoqcSAf+NVDxNgqhByq85baB34zWp0+t" ..
    "EJ2JSt3PYyfEJEQg6DiO2TMn9v/mGeXzjoRs/fH3J/DidMrvMe7DPYUC3/kFjRWwkZIONI5M80CqtcmGtl2le0mPHB9F4oGj0GNgQICdnQRt7k+tS92Xm2mw" ..
    "EDlKg8uL+fXMD9cX1udReQ5CjLVlADZ/TdfgNfYBEyc93xH/uju1MPr4/UVYhPFbkASzTeuoVU2EgNXEy/w+AX+E0/gpvEevE6XjTLpCW6k7t5k8SUCDlKOL" ..
    "CxnHHbxlAQzHU/506XE9aGxzn48H0gqZcnZWLQvqdmO22ZfW9x0ZHI8rINGyMIfhE62/OoENiQxDPZQaRrN9onTAd3ve4myGeaFrsFME9UXv09FKJWUDCLxo" ..
    "+2lXdy/3eS6RtWZKbndD7dZiGtBKmgCwxe/ygGoqBqvhvKfkXPWm1SxnQZ/iYSEEZ/7fTBj+SMlisI81/8ngoW0rdm33ihT8sx/4RSCR+ZlXbbuBpOPef42J" ..
    "TaHU2fnRq1hz+/6E6oCH+KkrWzCBOOv0ObEdUgiqvTvi/5hcMKbfErT+RAuClS3K8f+TqksMujF56rHSteHR189jCOHd0mO3+WMzYa/bDmYgqm/Yv0KUtgx0" ..
    "jotHxYqM2ZCFivJ4EXhEzfTb6VH2zh/D7MsWkLiqtdkCkrGS3eMYQy1WS0VuplheXCEDfUQimWMeegPzrITPXmJsuxN5gly/iv1guVhbWw4YcgDTQZvCS5G8" ..
    "0vaHct/IICPm2K48+H5hkl2DmkWH8OnOQb8ft2xpSwIo3PPJZeaUjA3H0naQEGKashk4mZ8KAAbF+2duM686AdGfgEOoPHdBPoSXVDCbOOZgDCV5kSL3ZDxy" ..
    "8KKh+ZidAXdFlxxUWdskCYydEKfGSxGhe53rPvBI8b+PFXwykyIrtx6Nc8zvRLpF/90tRmHmLvSjU4hnDNm5oEZgqIJefgi4fgmXfANBUr19qpmTyJJqx5rT" ..
    "j+Uo1tXuzp9gPRGMwUw2bKmMyDnhAwqxAppiKcpi6VzejGg97rsuBHl0P4pyfgaXfpqxtiCBNOlGALLw9zdrVT5+4xoKDOjDUNRhFUvZmNVsMeAaH+G4mgUE" ..
    "hNy3nXUxiwIWiHbgiZhY7HDg9s/OKZh04Jojg0hswfMxlseCtu7h56UhA6okOUbKxVTs1v2ohcy2zVdVa8zsV5hjsikrv7vEAEkTzBfnk6i1mFyEfEZdfYHL" ..
    "YOSUQ919FKqC4Wub3zfBBuqO4JFF953BVllttaTTysDopcv4UN+viRio9lDwzj14twtuxhjPWER0YNz/DcxP8VRupbHJXpRjgQSgwe4JgV2OSV7xWnc1S4EJ" ..
    "iX1TGvvIgtsrlFy4qiOVj2K8j4cyYhA8pI2M/JCE7hrfAP7ngLW8wLgyDo+EFEDl4ZkN9wd4PhQkmYCRkgmY5lQuNrM2Q1vzGAIOYyA2GqlHfu3dBwzDF1dr" ..
    "WRHi+B2IzrUYR302dc1iq7mV4kTRWChQZpfnMuYkqja8Iuzq53H148XtZwP8/zn+xk4WWDgLtzS0/o6RJvPoSGVIaY7ljPGSAPJ8G90jlSnStF+AhTwxJURx" ..
    "8SQU/FLwwJqC7agu/aeISWQ6RkJD9+ErDdWh9zjM0AjXTe/qfY+tOulI5GoPtgrmxYH4wUgIkTwMpAgI23P3o9KvQjPoqQrOyzlizCsEUxRmL78Y4T7fNWy4" ..
    "HA+3oHY26D1qvtNXl4tTSld5pR3DhCkoMg31Ub+YrsJffvr35WF3BMh0OBm0sFkGPCc2Xm2ujrfvzgrfSKKcwmPTx6ak5cgm7gdB25vrT9QmLWg1Od4QzORj" ..
    "58E7KIrpN5z1yNl8olq3xfehI634NJo11RuSXFPJ7uyu+rGTgCnMbFzaicRDkhzHUCWkXnMXGs62+/YoA8WpzPFhsoPGsr+3oAiYF8lXmZr1ODOTy1ZxnaSf" ..
    "WsSbAoIdHkNCDMp4aiL7umPRF7Uw6MWAhA5G9EHiavwuhJSZbH2MCTSaPmJ5Yb4lS8HxttX5bxJs1tcUP3uvw74IOWOcZrk4FSqha4SaFGXnStZbi6Uy5g9K" ..
    "UapyL/kezT/pCi0NKJ9mmmgXR27dAcHAqjPlsllP8lqg6MKQ/2AJnEiyE9pJMnTdFW2SkpzVvvESl1lPBiLst0yHGcuUMUgSHNcd8lbvmUE42WglVQ2nCWMz" ..
    "mdl2WSp0Dp0GSpj5rrvQp1UQpu4IbWp3nouH3T/HCaWEeg0j7/LHry+LHNggQt0q1uL4yIRINeTSB/kpPBwAHz9toZFuNxyAVIsAgj1T82w5y6Y/O9b4Qz6b" ..
    "rNPbW8bviuCIT0Dnu5K6tnDyqjDhabaCzETYn8vse1o0XyJTMNBeI+U9APGLgLntLKJD+XhJTUYziL6IJ0VFjUg0YdDhbJnjbrva7snsdjizchPyuSJFsWbQ" ..
    "azJ8gPaxtxhHzzKhQBz4x4EY1j4G1TDhPDPjUtoJ/X9kxqypGAHNZkUW4BRn/xdzjr0wshbiDROhtziIoKdfeGCH9tps4TNQ8G1DMoe+gySRlHeS/Cxvlatu" ..
    "6CNYeTBUCNG4k75xUje0xCBXepGL6l/xVNGXdba+Hpk3nfvTYKhvgh3Gntf05x41WZX6Spp3JldqY/jmysrW4afj9bwnkyelc1aObrHPrFFSaVJUU/IpD+4c" ..
    "ToqwKqxYMfCBo+Scs0ORJwi1DXGPPFAikNpIerffjQ0ysWqemo/oyXsd0QlS6zSjCDnUSsFW0o9TgN+iFlqWl7+90Rki+7Dm+wCvIfnPOokS4ClK5qGLhzzv" ..
    "am+waWvJf01UkY7AHruHeaJEDBfAIsobKzxoln5bu3dNDqO4vuxQdHCn5tc/lSdtb5abD2as0RQCsoFA/ZJwyDzqjTydgaUvQhfqHBIdDWXLIap/wAwQL3QZ" ..
    "39pZsZZQP6VgjxvbtLE00L262xn1qaByn/yg6nUq3rGLnb0n21LolLDEDFzTSqSOdRYfgIj6pJnksawsYKaze1sPJaKzreDtcn9ZbUBYzLIac5gCwElvIFRV" ..
    "8Tc1WmXWlf5QcN8BvjrQsoorCfqNWE60Wk37+e2arrjqD20FynLYrTWFzRzH1ahp7Zs7IEAupjiWJ5qY8qR1nMUla/QQinfDDSCAz6beBWip3PM9hqIdlcqi" ..
    "w3qDSzmuT9p96hr2JC8kxqpBSfqdQpCPPHFKsv87t8ByBbs9RmDjpSPp4q4rfWfUEwfLJneg/Rvw+V5nuephY2HG9c7iLi/w4UfETLysuKJeCKynDnK2rCUf" ..
    "qiseqJrG/DXCZCTPqi7hmpHZ9CYG/H5xudwJOWniFMxL9nkArH6TyQIJQQy8DGBZQDpKfB2kOeriE0cAnDTwo7QzPksNuJjlXiFaK6QLTkX5AUUevL70dYH9" ..
    "mO9wgaN+fAsZYn/6yutxRxakZQreWKWoyBMkD40Vh/Z3Hew2lqSu+OIImnQpv93v1O2H4a0nZ8HS/spENot5HOESI1oRyOAFO3ZWRnyyo1ssv0tdhaXX80hX" ..
    "O+is5kU6V2/1qrfvd9qB5Is5oVdILi85DJwXcYNiAn8HIiCTGqkgwW9tM84ztydnsjOIxH5bCkM2lAE0eHUS0aB4j7p5JccRv3LsE+gMAFuTMgxRe8NKJ+y8" ..
    "Jtofx1o39OWKNK0guC+jFxXecgJPqnSHuN6zEL2yABsKUZfnxnq7OjBZaSSDYyPCoB62U4PaS5cEq9gBiJqAOiJwff/I6S3nxzQAxVFLvvlVCT41D5J53J26" ..
    "d5DGHUnpGKn7SYK4WOSQEV3LkPypB/Ka+gk6mVeR6Ah86aXqUb2Uz7Nr7J9gj87FiziDlPKJtQk0gYcNFCLQdHQln6ctFLDv+xevQsUUflLtQboWFLynHBNm" ..
    "dr2GcI5paOVCbBH7aPYzJ+h+eJlE+6enFvw/zU+P94dlRwqEakry2Cw8Yqs3tbT+vxi33UQQjUDVElhZWgtfEGvWX5AWkMwSTjcFBSzDt/MeDbVXrrab6CWp" ..
    "zY2N6fNJzYsU4Svt5ApIwe9ZVPW07iFEzILYOM3ms5QpP8vMC3BHNH0774p2hQatc3u2HF79YfiusyWec4zM9qeac9aC9qzOzhQjzVzfOmnkdoK/fedeGWxu" ..
    "2ukkWiGBLX7Y2hXalMeRB33B+RhphY5/dl3b93MTlBk6HuA7Cg3U0USuAJdyxUtST6wIiFKQUeGKezAhG8pG9yQpGa71zYr19kCR5KR4ZFpVLUTJ4Kj7/PM5" ..
    "bHaSdL0PmwlFXK7iiq7oMFcKbuqUC9GUSUlRGkHURSPlIPxDftbfFh68lK/C+G0Ortipxjfu2deKWUDmrJYhcDrvc0itwluubyRavmgS7v9TZtg1xy9ImDG2" ..
    "IwHd/xIpqi6G5yGj/cN63vaGzZ0cuh+aMUU9fzx9C1B46JhRB39onzHicy7Mr9BjMggqV3oz13U9oEvMYhKbt+eF3o0Thrya6vs2I2et2+e89jxJIjEbe5Vl" ..
    "7bTvaf4ftX+eYcMGa+qd20ZFr+pzdxHFA1TwY54/c4u3hDZj6GIARC5DmeILcWCwoyMtOODqaq9axF+YUA6JYdSeeuZ5GF4dcjzGPekIxzafRvDlQnsNY+5n" ..
    "JxERToSJ56n9fvjZuNPN4ixeleyeicKg/D2IYOurLILCQOYMmRahuysMLLcO6BpSJFNrG9HVGn3QlGcXyeB5arms0bnZ2CGYZyDpRO97v1n5h9xfbL6OEUP+" ..
    "Vu4Qec6WMG28FJWnlIlwTkTGyQAwgpb/ZK4IRrlAyZN8+3HjJAI4mb2I9qE+nsjRjUC9gzNp0nPOTwjzEEgRLi+5Bx8HFEue52OCjkozuFqva4OpeVxhDkSa" ..
    "M2B2h+b3kuBkIl+MMVMTsEIsnbail+KSixm8crJE4stR65cdbOjacXMy29F8ag2n3c0qit/T/V3vDQZJNThyo0JD7D8QqOUhHILW+hchnh7NbSJz3yaTeB2W" ..
    "rMwkmFjlJU9B/DGAfW3O1G4YfEbVCg6NYVaHMwflNVe0kNdYTRg+pRKY49xz6E8V35JNXczEEL8cy+twauNnAuxBRTdmLigGLTFrZqAJkP0D2lGXaSGwudAT" ..
    "2ekbbyXCq+wRxPg9/Lusd7sw5kK8paZLEKI8iz0BZZ6OFCHAn9Gvjytfu+ITaNTyxp9hkXZftco+ErvtB78XL1VFL+yQy7qvK/xyvdcgfpXcdQFkcw/A05Kr" ..
    "LvCqwvVriFIbPxTLTgJ1wBWW884mqLZ89qSevlPtdIsH8K1dsN541GW22jFn5j63VVMuFsCMSUvfPdJ8KclTDonUIGDshGwIZUSebC0YqoS3zhy7HtaAdklQ" ..
    "YCF6ZLwEEq6AoawysGoF/AgVImXrdWks3DSJ0/mGWCO9TJUDbDex1AzZONlXSZ/tjSJ9Lmw2fyQh7mZaBphSwvZKpHcoLSmIagMK7soQUNJ9IcpevuQIdO7q" ..
    "414X4HebU83iDgzvQ2/3CspiraE1jnMkQRLtGD939yAOdh56CKUfr0cBeoMzQDH1jr+dodQfIRPLALyOw0pckj52ky8PK9W59MZkgCQiZ0Q6G+2bE5xUKjym" ..
    "zmkKAAFPbh8xORB2c3S6e1jLpB/6PX3gxrQAH6mroJ3wbBelKt1OJ4U2dzYaa/rUbq2+u99GFCWVr1GQMPdoWxQWLf06dKqSw4f7A/jgHHEloag+rC8mVA/9" ..
    "mcomtJ4qS0RebSgm1tL+F47hOP3fYXPzlc7jXJ7oZXS0LmlzmT31Q1YfRmjwPNbCr0jJd3B+rN1pl3CxPsh0U0i0TtaENdl7V5QaM3DbYBa/bEQnnVuFFV42" ..
    "Zg+yr2HcW60eqvdnfrFJaVcArzcQcz5HoqXaw3kwb/UX7oXJoM51639wYv6y33lLxLI9p+AMSPofqoc5FQ7Wa9cF2HDP9cwVmyEhZfbI91koaXYKpoQu8TvJ" ..
    "1ELC/ROvJ+EbtQbJs7Pq4+s6xKNA3J7vbpQh/oJi/nUdtohWT1zHXbebcm8QKXeIRRqCTd7YIXnD/zTGYESqwWWzuRtkq1o5AIS5eqloM0IO9VGeMW939765" ..
    "QyQ/BQMNG72WkKD39dgtAGkB/ONofc2Y1jFG63kJ6tWGWtqU6Fd6yO1XEwM+KpWcPa4XMBQjEZYhtmmpntH7e+Y+EK8Ci7FWOCefCX33S+su5uHl+W3OsBvi" ..
    "/1j9Thg/Jnf3vUZSww54VOL71S1EbfWgmTeLoSzjW7RXQg2soRYX/Uf/WYetrHs5XG+C5OVeFoRsZYsiLYN6Fg92SvBhNxsNGTct7z4wmV/yXotuhB6nmQZh" ..
    "8pkGgpHfHn8oPsYN9J9U8zrpyJ/5aqDbuqKPySPKYTOL+c56eHj2VLeKiImxHFS/WtdaVXblUpHiQ1d/01cPuF1phppen5XHiBAZYvp3Rd3WX4k+v3qJjdOA" ..
    "H879Zp2gBSLXr96lWDx9+t35KoCABYEEzfhi12vY21bpFCEX1XMdh1Ft4MYcw31X82ER239AaKYLTZQ3TV34JWdw5GCqGfIvC9F1HnytnLlue6tRoSoz8pjE" ..
    "YsaCrgxEWaVFebGNJTDHt8h31jsd/aH/vtSg2z6p4oFRwNo4A8HGnf1yA+CxQj8rjxS/3tL0JPXZeBSUWRaLS2D47t8vzgpVrKbU4ATmBDpsev6f3gI3nG/E" ..
    "KSSH2P1ZZWZoHA6kSJqghFb4/0UEV0fJOA0Tau2ZU/m+Sn8kreoimCbDW7rQNnkjchTKKfmXtXvN8R3DPZOTh4VYBw5gYHiJv+ARPQNTgbjx+FnGzTjWw3BR" ..
    "tmiePVd2aEuk/nPyi6JorIHInegqsImnrlJ/hIeUULmmxRYUPJZb8eUMXu9ojcgPGUvnfyAGY39zqQVE7vhxZnZLZt2utZyg0SeSY+m0a/d1oK4AGPQC2Qhl" ..
    "t4SOLLDekRT+G90fUjYZs5hHXpAoZw4KdX1AWXE+/0PZNDGhB5uuKnd7ACAOIYmQDMlCnMqJIlc5hZVgdEDy52eGOkE92BSNoJvSTPw+ZR4R/85KfG0PO461" ..
    "uJfSI5fy/aVXHJQ2YfloCBcGy33yyiSzqgOkIXbjpXLZR+He+t2i5EuoEtBr0RAkRG970Xw1dEf+rEQXgiK5RZyi2XYLxssEjyrycWMDJGKCy9MZVXVp9uT5" ..
    "6P3/rWOQMDR+kIPW7WUmtLlpyvTGX8JEYyHZ+TlXorFhuQ5P2Rma63pDiLkP5OHPCSXkSvkfKDdtF2oqKA+gut7ska1zK9AfIrTPGIkV8PdMuT6yhk+C2iHR" ..
    "Rl/PaqOrwJDwrqJlligWk6go2e6MnJrAqJF8axPNAgArhKlTh90XT/NhLjb3fnmSTJQhL5ICNT9XK5FQ/BZOAJlXvlTXCqqInt3H/TYUm6jJH3AAYPiDOXOh" ..
    "i//4X8AzkR+IkGTwrvqcXiL/gBVdBvDh0Yn6/AgzCbT6bZfRev4mY3KIftDfA5K/ugq9Cu4y76jW+cKHQesrIZY8bmgf5PwklTg8rXjyg/JjIy/TheIW8QLj" ..
    "CMHeoJnMVbBZDML1Gq2hevoLPHsaEuBq0tu8KOEiTut54aARXBBZM1Ncw5jaD3KPj0ydiugdMRjIPCOKTVFjNEGyotGbScBv8i+SgpG+t06DRryOrk6fcGon" ..
    "RQP9WVFqjDtLDGsaotAS3FZYz0OdyEs0+mRFc3NE2tzghi4n6zTHYkXaaul0oXkc7MMkQRGdO4wjMdZbrIzDcFgygCpqiS/RVH8YF7LqC2O6M3Rzb14g7fo9" ..
    "dmrGKxT54LUw4WiRMjOD8ij7zi1sCuGNfDEO3ARoDzZA56y5B85RsdFpGpaKrtFsEaoFr2p+R43SZcqvJpRC4mAlGvo6ha5tcR4vSW20VGeSllcM9gjJw8eV" ..
    "lBmFZkMjkFshJTZlIqpYeYz4hRPvA3ffMm9/rrCmy8TfSJNsc2gGPFD92/0NcH9o3cLhXD/5cylvo8Y+gFEoO4qLEmATRLDy84XP9cdKR9O69gTF8Haej5r8" ..
    "YKQMbMS8KSZDaFqBq6V9tFOdB7RXMNWzFiiGJZ0Ye0v+ag3YOHAT8julWqs77um/vM8AECl5qhdskpKr9XkyTeqLtemQBvNoVMz/CM+di0D6CtfvV7aywLGf" ..
    "4GU+F/1UHNy5cuilEjcDDf5lOXKHzIBZVMOHhchrNoglkbAMOkcbnFOPlPArEVpvn+rGQDR4/GK9BKkdR7MLUTtwl2cvVvZ32a4E5wW02rYDzpPm/jaJRvvQ" ..
    "FCKH/O1X47B0Y62Z/irYCbj3VaxLk7qudqXNXB3VFSTERzd6M/1dyrbJ/svINJTAABrLC3oNGb4rWivdZ0GdQ+p3Y3Y1Fayt6kKt1D1gTATq/INnkJguvm1W" ..
    "/bzB+SAe2VognBmz7zVywPgaOX1mkdJbJEErbYyYdhpY3EOWxqq4EKHU27zqmsOwalbwYeX0qgqpU0kMUUACzb394aDac2jtyhEHBNkqt7DGafzf7Rf2wSbp" ..
    "Y2VlGgmOXJ80Sg+f/pe8pUpBuCd5ekJC6uVbPW35qF5ZVguAF95ovSHpesTJOKh9g60elTIhF4orscWeZS1TaEvqSzwFP/J41AZeOerTf/noVPo2S4f5a9re" ..
    "1lA52FCeoHhqIbUE5Z2QyR7MRC8dQ6UXLQN3NB3g4Eda0VNPjxZZBAGSP0PNYtLwAigmB+tKv1ZdJlenSOoHkjWIRo25IFhmeA6SUBIIIZhgmF+i8sLlqGM9" ..
    "61JuoPLPaAz/AQOZ+ISRham2TOeVvDKwlsGiMUc38V1FcMTcQHUHhtGfUu5/5w5sxy0uI41luYjmZpdR6iwhupNHH7t+4KYwpmXV+faEkid3Jxgk7VY/7vq8" ..
    "h3t46RlwW90kf3XtwBGWLfiGVkRU7IaOfpKo2iadlVi9kGIjaJs3Kofb6BHQU/bK1qbS8aXCZ9DAQHA3+vzeNlAN7+EGoT6L+Mscyz85kfWBDzQb4pJB4CfS" ..
    "JDCRje3/9SU+8XvepawRQUCTvZ0A9k9QBC8r5YQblyb3rOoIMJTGiqwgliK1dDorPrrs6ghIUzivWmGxOuC54KuaNWg0wPK6zMO8KpNgBveboZj/Npa9100j" ..
    "PXZDRySxq8DSM8HMXfVaFH7Q7ohZfucwmiZLg2fb/6PY/26gZUoFL2TxruusNRSCuRnSsWRq5X0a3FbHouGr6rPNwQvud9P5yU4VVw6qAbEuCH615i6449zJ" ..
    "bv5cxIOw8dgt4LMTnMNnRhNkDl/NpQV36wa+0s7SdY/K2gHx6av95ViX9pINII6htCcxNR5m0orEQvaH4RlvW0cHhe2LawIEiC8gxgmhpW5PRtwq0ZhHrgYP" ..
    "rDtOUGSDECxEKE97er/uzETIp+sukEenlO8sK9fBAw4zMF1BwhrNmF9XaL8H7jBxZu8E+eWV8Z/JPZSSL8+rq5oJYc6llChCIbfQu7Uq2Go2GnU3EtHrA9fj" ..
    "lMvLmMHtVaLnwUmC29C72UXTJ/mvQcg8bKanJOD5oCtG2ViM2OJ/kGx4f2hP1OYZ+JAAgX/5x6l0zr3QoOLDF+W98k6ApD958vuCgoVZHiSvT9NRNeHtaSyl" ..
    "bbnF+fWcZz6Uyh6rqaPEgVAujFNuCioJuw4wKRJvoj1QDZDr2pkY7j+irUFozelsvadvpsQsGAAT8JQpParzgvLVg97cu74+2KgliT9XZxRdfwRb2U8LlliR" ..
    "h2ZGgqwZ4cNoFxfYHivmLaHTPnLBDmluG5AL3UPHZK7tIieQ5SCAU/BymwhHSB7tjqGylxijiOL+G8hEDM/k45kC5sHG5YHgsZEg6lUcsoQ+thqk8dZ0UiL7" ..
    "gPFy5TGNTYN6QdhTZBBL+GsImO1B8xvK7JJfk1qp+5zjdpBk4QXSGb8fx7NbntvpxtzdH3FdYhpTU29cZDO/Jr9Cmdo7pJMybeer15gdozV1luX/AZWQyn+1" ..
    "YiZC+FtphWmeQYMyU27/O6HZ9t/JqRyny9sH1WJxmv+7RnzyRHjm41l/NEpxiFlo6AcuAZu/vDighSqD8Sz4t++Xrgr1W3Wd2QjR1vNEkl3P/3nUiyCmp8Hd" ..
    "ssT3vQmp5gfDCzTX4eyv1e2GmEGQUyodjl1fRckTsGN9V1HGp7u5mN2/vUQHYJ+PV1xMdnrF3RzNy4aXSDQZGxVUb5qsVh7JIoQTSfYhbvALXwlffdyxwxxH" ..
    "K3fpwcv43VzNBgnsbvEIUaV6Z69rwzZkc0ALLr2wEFDk0DC6ZpdQq6/EFazndVEgfw91SrhUYv3+mA6SYzDXUKuXNpw5TXhCVWmYDIZc4lAUS3WjjZyWWr3D" ..
    "U4/xmuleGq9uVhHzOcY0P+cuPU4f8UQte7TIHM5X4b1EI2XrbHrNyK/mIsnJHOb3Mhqa7ZFw2OfZL/IDDui98B9duwI+bSibjif2g12nSDsasUlVzryb1UNd" ..
    "Kf30tXDwE8lR0NR0UfKbWGp/U7oErHdHLWMYHN2ZZknfM3xJZoCbN6w3rR14XP3ggoK4FCl3DOX0fu0rLM+UBUN2fjdSpqvI+P1VBLcdpSZirGpKQJFQ1bln" ..
    "cJz0ZjlOWQ52YTRKuIRUrDIrB68ktFxqLKAGuKwT55WRZwinnqpqf/pARCFlbMhcTj4key1PSoYuksQmDrNknr3tRgX553PuMhzWQlty4WfUHA4ZlXGC5BZ1" ..
    "SCIKt8xvOlRZcQzo9YxVtVgFK2T2xYncXO+nZsbKEclvTDdSPH1me7HOtRBKg1EhO+b2Hmhqy+IX9spFySRg1yKBOi9iW6Dex8vciNOB6V668kqMOYH5IXoW" ..
    "pnX9dwVBW8B3nGfjBuOILyg3a6YUY/SFW0/S0tTqwzbG7F/rKNF+bOohVqFfcuZaCuYWqWqQ/jfSF+14cRLffOAo95PPTgNr0rgcZEazNSJVHU7XJzi8qKDf" ..
    "5mB9v9fCekb0gtMoscvrAQ6t5BGP8fi2vx62OakgGK4tvdOMmuLWGR6xrPodyP/RXSGn13NE6ZWXQSzdUn+UYdQSfWxaNjGsJYY5ebj34Vn/GdBy/Jq2Fq+J" ..
    "80s5YJLqynu7A7vTtvhzloba1tKmv/DcgHHIz6TKgqQpKnonJ5rFPKGhL8ViSwWfgpdXm9ZJ9heIGAosw1Q8MnXeQsvFDrvAkTsK+f3QuU9RLmJpjMHxR52n" ..
    "buWWmkJpmsuySaa5S/sc5Z86SrB3CzoIq45gVy8iuTssGTJVhCqpzbNN1VR5bhIB5ZH/BBWTGxRm7iCQTm2ymi1EfhQqORjbi27dhnPpm3x97xhgj2DW8ect" ..
    "n0MI2uvnrn4XsN0ky1Fo+POev/CyFij1yXQcVzvDX6fmnhhVBM/afuIPP43j4Jq09oiYFoxHmdmFkOEYGvNT2PlIH7Eiq6KMRJLYuTnnOrGL07iH4VSNFeIk" ..
    "IR187r9HeneIkjlqTMsvpwoDd/9PCehuETRqgXKk+PrPZuTDrfR3Hf1rbzF03qH2D8ttgVuRv3wnSFKs0oZAHsfZdG9ih2nIeIwqbWAuotIPnt2jW/Zk3uOE" ..
    "GDuJ9AwvdP/ACsjaYfgpNZ7IOPQdc05hDrQI3AHYMfLJkDIfwwQdc68jBVP1/HJ5r3krMjsDwMqNdpbm7bjIz2pyfo+7FMJuVYg1DjcrZ+h8M5p5byQVP958" ..
    "KYUw6qO388HZO8IF0MuKvfroNna/FBokm5iuWY9nRek/J399HdgrlTXUaxpeeFfcP1Xbarm/BBl2FmJNnZAb68EJIqRgNpMsCkVwm8wnibjhMfcI58coCRu/" ..
    "6Yfudl/setJ2I1yNsKIQ3mNGH4q0RdCx/qofG/205D1iuQJDAf1scE8BPh3+gPUa4iER61RnI6YykE3BAmADg5EKsGo2ooWoiqbwK8cfK0LRSb7WfRK3kurl" ..
    "1cXsrhH0w4BYAKSISoLL0NDWCDkx3462SSVoW0LeR/1DAU/Dk1SEN3ZMqwJIL5YdFP6kxgy+y9t+MXveBwA+PyQ6CrDGyFj1eSfJ9WizxVxkVxFzouQxazcL" ..
    "Iew3xSRXD8We6yOhCExQd8k2Aw0a2bh8+fxZRm6FUEykMVJFQjJFwW9rmdtQshUwsZnmOA1250/BZZylw6XWj7gxdGhSDcfH5Ur5wn9y7A4wAu3HpLFO6QSL" ..
    "nLjPeCibNu4sIh93BpSiKBILjoT1af8oXuV9LpTYzMo87OpZOpT4W+nlvwDZomQYGkAL6QoCABcYEggEaLgOPzKLjb0b1dWqUit7rrt8PrCklc+bCzjbVErz" ..
    "tPoH4qG5I15uKiIvUbGo/Siis8dlc97YFJdjUwUsY31pVBNo3I6r/zAsFMz6/Qe55o4kkZ6MFbYHRFVCqJ7sJkKgZocIP/tG7G6HJ/y2kthAl79RxHhXuN9L" ..
    "KoeqMSI3lkxoSTeU7Y8qAjcTNovg+Y1tzTnRK0zAC1qJEZayQpSdGZxTEtM5P0yjCvqlzOhViffbjVX42e0HlWs80AyIfNItCJDmmzxRh7q9K+ujmM/sr1yM" ..
    "eHj/UHP6X+cbFvr2d/nK0PUhfNDHY64QNZUZebHvQpEBnI66Dy2+GDRm5LEklujAd61qS8sDNOLpdyPILJifOLmNTTTiG+aap3vwG9y2AGfown8FElMYGCVl" ..
    "heVPlymnb7Zt8jUUpQFb8Cxah/Enc4anhvRSQrYoazO0V6POPJnMYzm3eNU+is48/KYCN9bMA2SDEnPz7KE/Ez4wZCUVSet7g2bltXK19VqI0A/FgAOX33gs" ..
    "MT8vjmhO1VgvA0oAGgXjX4/XFfQ/7vB643b/zrnoRVkxxwqXgQQTMFZcdCVmzd7abAADTLEFdjm8MM2Yjw3VjkPmJZ35t+pVWTZeZfF0voOLJgylzZzrcPIh" ..
    "lteXbz722Z6w7Mh6ljgBs4sMjM3RFmCKwc/rWwMYbzJtyZEWiDPAKoyNOzxt+hAcbU9/RIccG1Fu1/pnGl94YRQitm4g+GuIbzB3eTOAUUHB5B14L/8kc960" ..
    "0lY1bx2WctYhi51/TDZWePAh6bfOh7q6LIEJsV+q9669do+3kXVZein98J1eNs6tFk2usxHdRU9hy8Ey6Tv6ojH2XwOp3eLudQhei11yvNDby+bSrNlM8re5" ..
    "A5ZXoVAXC3wLKTQ5lJ82n0i36ZE4kf7rSqnZiOjh7NoOmrYcubDsKtLShwktvnEWn901gGtToAKKSBaLSwE9H3MrtUudYpNMlV3rOlk5uMwJWlnthv+3i2Li" ..
    "RmVhDNdHeLLH4lUgIX2UCjf6yrMzdrSsIdQx2Yl6H1sJkHGjZAnpjoabK0UG9dHGZ12oPVn7goJFPXX9GytxJEIVgrkdSZBFnHZWwDgg9olOHn7Uwn8SRhaC" ..
    "2KutT19JzkcH5CU+SjSpRou+vm+s4mGtfuogxeCBJwSgArZcFtjbkNH4VS1yzUmpuJ1fBngFf1hIqX/hYn+6CdqFOkUO7dELg3E+S+zj4GxdVaFzEWcSz/oE" ..
    "Yx+Lzg23u8Q8FYLG5zO72vKO2Vc73K/G+lpYEhlE0YGMRgAY2hzjRuF2xdJIloL4MeDeS0ZbMYF5LsXdpvmQYijCoecGcrlyEvtWNgCNywOxpFfr5vy8bmVW" ..
    "DCI+mEhmT8/lhgJ7sdvrj87wxWUpoiCyaNM7LgND/iIDTDoMsb3Qh9r+75eosFW2WhFW31b99Tu36pwqCg99XefJOrXFwr4AgFJD0HC03hteq2pyn7lSG5v/" ..
    "2i03Lq2lQdKxDtY495B3myx20kZn8LT4Tr2QpwvpoVNxASxO5cOT6rxVXDAXOx64A10BMaUDsYI5d1WV+61gCoJCb3hGiogYvmtz2WevEOMqUhRAOPV+/W4g" ..
    "ntS/b4XvRbBFzkIb18AkvagQWKkTG0zicHPgiKYm7Ip8BYnwTqbyKl3jjPHPMiVsApnRv0wgsLvfNBw9rft7w/Q5aw0Z+8+eH1kOt6aS2qCMq+SE8EtmGqFG" ..
    "3baDqCqPIcgD3Kniv+hA7vbjFKaHfxXbEIO0WVIGoghNqGUmNXzoiI4ARJuy0ds9D3CkfpNJ7xXwnAXNkdMtBYSHv2zKWjAonc3cYwxPdALi0vQnAk7qBrxR" ..
    "DSVBzbIw1Uf+Gq8KeZufYIRX4GeZtrYk8WVZKv+qWqiTQPbFQBP1Hq+X8qA1MQ+MbYL793x6iDoedsRn2+ILn8uiddppo9e8FGQ9Oj92NQxvqL7XDqBtdkNP" ..
    "QVYzbXUXR8RbjKRbH5Cd9mz9enk1W+wpZexztSnL/ZyzcafMjnoB1cFQdKW8D6x1EZi2+PhAC4mrWy9CKPvfqkJu60ssOn9rXgnMmCzBaZVBiWagp/ipRO4L" ..
    "IXKCI8CFXV6Y0e5KQvAcfTPTeSl/RC3+WL2vRA8RLfBNCFF13ngrtA82b+RkQlPeTeAvmjS4DpDp+zWCu01iq/awBXdKoK+pYdWh1FNrpAKxwLOtXAqeJTpw" ..
    "q1dae/or0NjwGEstJ5Xub0kMNtFYN94D52P+mFLhJJxpHkP1NvwqX+XPkL0W7bCOZyoohns+Af2DY2dMVtDylv7epCWgt79Uj44ULfUoI3uyRqXsUd4KPsxW" ..
    "mQyXIk/bxF2nMp6uLW/dgfVcJMeFOdA5t6ORrb0h9PQIThHYtkPv9db6S73zsdFIYEW7Kw87zTG4O1k9OMarNDg0FHuJsq7NmNx99zZeNkjv4TcVdzILVT2n" ..
    "AzAs52/YKkEP0DX32Kti3JJv//uGVunlmXBlbqTlwAzj1ltrYldvB8Mh0xQzc8IjtOhyTgMgsCk99HI+8sd2ZAD37secv2MAxa0H1Jt9Zve34Gq7uPUtJj8P" ..
    "IyvHV7Pt1tddkZ/z7B015oA9yC+xLjEJtAqtoFzCIB3edpoO4di2bvb4SgXxwMJ44X/jv/7pCVpE57mMm3zDNVm7Y+QEWY1suSDozn5ndm4Dk33gwU1xKIqo" ..
    "Ie5Fgcgr5T+TWJUpYM21qO9ALq+qdummf2VPBbraG1yBfnZse6yM8ad1ZoB906rkuC8isCkFIiToLGoHCIohTUqDRcjCFOwfBaJt6U2QAAAATefwgBfnBBg1" ..
    "STlD+cBriZKOdpBxtcfP+ruCoiGE1+o1vSnK9ITyyvfSYffPzCg1j9FcyAia+gJI9HCNFUZf7Xsricf1RKc50SQGNSSx963JBf3R1+f1STOpUiN/AjrlVbS1" ..
    "fl0/BKcaBdz7rVIMjB+tDXOq6Qfw/S+5GG1ljMa392pfcbC6W0pZRSl2W7I8KY+6xDp6bncBHWEziOYdlX/d2u9skX+WJbVGI+/df7sv7ctWLaPtW/zMRmSo" ..
    "HE1iCNRlELcISGEsEFIZEfbNAIBa7iBNjaFH1sSu3XbqX3JMmAL+zbPkXqGgx2eFffohhrqiuMEo4tOUyAl2QQPN3x/T+KkGs5P8sLDdZafyv1OT+qb+I7Uq" ..
    "i0i8SkdxRMcFxNaFwp92epvsWfPeb4K7FYBvBZ4BBGAAsVx/nDfwT5DuA+rVEfBZHB1qBRhAACrKAHccIpSi56GRmG0tefGKCFbDkIEFZ39JKJE7C0B6YNTH" ..
    "iftvYFik3L4mqaELxO7IXUYaLg8NyNTiuKWsjb/esinu9HLw7ztLpQESzlnlDoLADU17VdvZ9fgYv5CMC8QsYioLYnvml73KS5KfogHxYLot/jOSOkx0v6W5" ..
    "z1M2FtUXmkLnAtiiUl6GB35aRwaXL07gALik7PnL5iDa7QqSfGmxoarsiwGk5SADV1QlPRNC7BZjQc8Q/YcxJXl2Cciw7Y4QMInC1Q2+6fsft7TGzfQ2OeyP" ..
    "ht9EuyOIFy9GrqRux4fftcXHu0nCd6Lh/OWFDMBfe1pujdLnerZs6yvr64+6vjgjZYg4AP9oyS4q82KKZYTZ+wzZ2IjWhP8HfInDhqqkYYtx5bfun3FhlipQ" ..
    "tPW5PnUV48a2Px6cbMAmCybM/vPdXscAjHaKXhGIYbcawbRmmsyrJA98AcLGITicIEt52gewYcriF42nWVDYodb8kk5n/lg15R7Ci6LpIieYEY7BoTUELltt" ..
    "bgHvo/1jzTdCogcen5ZNnL5qoczCAI+ftIZ9UgTgR+CMZTlzNTxIu8IcD/iE68xqBi40smEH2wJxsRWqtKDFYIrRtRAATbKotHP6bLRQ725Ai/n0Nelih7xD" ..
    "5WeEVKXNI5BZKqc78sgiQsn5oUTc5jHtoJxlbZNheG0JgpptzJDABnrs/ES62KVbo3Yy6I9kvSZ1lv995w2/L+lRgBZNJVxEEr1c9sG9fGpwcyei7ClrmPMN" ..
    "dewpun+7Wtl/qpqc19GGkGw+Z5Icz64B2YcKo95SNbGjpLRPcx6Mm52igyhTmwDcOwIpZDb3F3cGz4dm+0ugoDrqTN+o9/VrH270aTN9NVLxXIzp9uMQIo1E" ..
    "+zwf/plGkZrWcYe9HLchUdo+sAMfwlHdJ2gQ3SFRZYg/59cGIsVunhIHLDlsLmXkVKivf7nxc/Yt2KMd9WkBbxKgh0ny2LAG5KNlLeznqgOJUXxCDkXnP3Qp" ..
    "U2hU7iIdgS8hXnPKm0+nmsRg8kAGrtRjn8km9Dc6kMP8/bNATLpfugFmQg3rIbkwy7jtKNH8cXTpZPCodzoDsFJYVsOtJH7dSsO99i95sUckfmXoVM4R6Di9" ..
    "kCiDq7l9mW3SHscbVe/Zy7Fgl54hXoH3z2XuEnGrD+SxTjFtsLyvGFKn9f6CayagqRas3LnwKLLlIgXvqt7ITd5q8vpX9Qg5As+prOZe7uqn8QkkXl9bBBQK" ..
    "JgfMGczoFW215kX9uyrfe2DkU3OwdBmQOMUsY3KojdxWs9IQmiFdcqPycbBUtfL4/i8FHMNM7yjfy0RNwtI4Zk+MmqtMFLPuLI5VsrbcB+AqoUxoQ1hUU0In" ..
    "Z6odu7RODGM4yfVCAAAEFsuIAAGGXC/c8VZ88bV4MIjO6TWfo3IQqUw7NCh8wP3mh+7tDoLWsv+FeXGi/3pIME3qvKFAdIB9xBTq3GGdCR91WtD5c4JoOP5i" ..
    "G+OAyI0ySR1U37vI14rQ5xzdCp+Ufj4AvHDvNqjUH0hf3WJlLAjD59QPtLJ4D19j/7P2mwWRJnk0QsVygd6LrRKnrAtl5BdOSbhMwirzTS/HDlfVjqtuTMu6" ..
    "FhtdOCBNLJOG6DAzmQRtoZpbz+q/deY2t5p2WoeQlce9N0FrTO+EPF80bLXpEVRluO4oZ0546nU7oaQH+Te+vdduphXqNB7Pv77eGTX7ZfZlOaLag+iBGP/2" ..
    "AWsUKO0hx0ZPPKXzWTaWzhVCPZ0QsORagJl2lQdb0zlTUAXVsOa9ejgrnUJP6285q9XcvQsAXgbuQ/s35QFSJpkjOjajXbwcbMikpSrr0Iyi/5JxpHzqIKt7" ..
    "PtHAml5SFeKOstq7iYhvBYEIAooX8q+fZXle4vGLuFpZpskW6pU3XAX3ffERNMk0Ex2DEiQX3kH7xPfpGAhdQUdNWDqoOvPpMvqYvsaGN+9hL7DrFnozpRI5" ..
    "k9nluke5L/vfAjqtJviFcEobvWqUfpAabhvAXwi3oPNXmTwUKo5TDJU34dkszga+ld6/NfiddhUfZesx1XrBI2vErP0wKSpXVfauOFqoQ+6hRLXpY04ue/Id" ..
    "/iJxeEMoH0XeT7lB5scpBOHy8axKtV0nH/zZGf6+0trbAPVwNKqLxADXQN3maM2PAa2p883puxWQVHU12uh18QAdgBKa44xpYKeWG5gduuhQqToA+ofmZzq0" ..
    "Ot6GO1x5fwBcqOvBUIr7QzvbjwPvwHO6OTCSw/QvtbAcrJ7JC3Z49mqcLXSOY7b6cILRFf+5dAfwfEuO3PDNZwti66jI/A7qj10WWEl03twAJCa2p3d8pdqY" ..
    "GzOOBrDohbebq578lUMdHsd29nJy2935bangAQ3IEyGrwwCwcHnKtZMhdWzO37Zag/Ak1HO7lv4DiHJAXwLRVbq0V85uEZ9PlrLi4EPMerLk/JyxXp1c0zLv" ..
    "q0lQpioYmKXPxlZCM6hI51oCV5WdEZcqweNRAeN5ZAS7SGvC12QOR4sdpdOuGceqxQJvy256LRF6C7ZXpynbHnTvngOrFT+AmjA/SuHe+BPHOtyZ7/lhz/Ts" ..
    "RTzxMEEg2tMRnBt3zs3GZetHMr+DV+lZ4BfjBNeV9Cfk77QbRjK2GGunUIVCr98l7emwQlGSgeh57a05cCLFRuXnaQQiCg5l0l/gV/JKnY509RqoT6+BY17h" ..
    "e52aBchbJ+rrI3AaxzaGSvHZMHu00QJS13AsrvjhmuugYvJWZN8XYQNVnuTwuxV2peqUDIVTaX+cY06XyNT9vmi8gvhmaJV8Cky63/YC/JTPQVUo1dYh0Pc9" ..
    "5N1laPoiQH90WDttEnY5Tp2Fc0SEXDEft+OAmWYo4EXui2GNhAfM2qubH7HdzxuuceoXaFooxpRozYEudWqD/Np2dAoFOr9IKIrPcpYq5xs8WgIsHKh07r6S" ..
    "5UBTNdYChhjAEpWu5v7VUOEOmKrhOF2McfO7drwIzrDL6Vsd+HA9KtHZ+SpuquGSLlDsaMwMQgLXVbORqwqSx/HciY5k0aYZ9CE+4yBNdhIAAAAAFQ6RYf/o" ..
    "AAAwqoRnldFetOfqFjJuWnWrip+/nlWWoBQCF2/8HXZ+V4rOC/UxG1Rq8hYqUwSuF+RLNlehLyXXb07DFJlb2h7h8bZblzv3KAm+Fcv8nXsO1aVuSdD3wqIw" ..
    "Jsw1BSU9lRWt2begxwvNij0rIW3SrsxPbkeK06Tw1bOL8fzoHSEDPj0okgsoXe/B0J8OUKP1wvp4cOvBGGuRGHpNAAKf9VUGwkoh8lFFXadXlrVn+mIbUTfZ" ..
    "Lqd+mpLTIOGEdKhtEFd4W6nzvhbTzyGQPiJza94E2LDMPgkx0+/WB6uC6UQW12MtAo0+zlJFjcndsIztg95YMq0OVUOlqRzWj2/s07ar8joj0DQLsQsLx8Bj" ..
    "WSvcLIly9EU61033RbXDp8q0P5/HYdohEGcrKqR499yCwxCeQ47O+ReRdxcMLYvznexzSwIK9/gelh2kjys11gsXDi26AaD6SdP7t5RNjeDjy5/U1xxbUuop" ..
    "aVtBGx7sFSJbQpIo/euUK9nCz6fb+Pki3trNxhWhji3pXeYmW8N9X37xXqr3uNEV8Ngf8SZNhOIbj5FfDKTfeFrONBungw1WBlTvMEqbxGErEmnh0kDkGqmv" ..
    "FGChh9+V6DOgOKM7q0dVk08oANUR5I83N3jY0yILh4/AdyQoinr+dd9v/etjrmmAh7miWGvy9eLrlpFvNcalZjQYgRj0NuqknV46G16K5OJ+2fNERS3lU3M8" ..
    "OicueLgqpjrBglvyanlclKp4JcXmN4GummbBU/HQ1M/HwPlecCp02bqic9rE+HnR0cngIiXuCSQa64VAS8zECGgKeM6VNNQ5+ynBSekQtXRkFNe8saVxix0H" ..
    "zj7KYaBglGeVVn1raoXTZ6GMvy3hIxAM32yxmjD+oLCCzF3olqIKgnCDAu5UPy4kxMnBG4EmqC1qDQRwvHsKtP9MgobF6544v2gu2OX1DoVcjWG8O68vQCLD" ..
    "6ts79ZdW2ECykgkTjPXS50M4IoYiIwkzaGH+2tlJOaOLW3z245mXJh07g1c6CG/lRTX6zE5A8mleU3hfbl0Nsu+Sk702FMri/X1owprwrFpcW7ReGpGIlP5O" ..
    "s4LleTOVlI4AvITyyW4AtYZdcNV6ycBzDe61am4Y4lWCXZ11OPNsl14oPNWwj4V3Xy61Q5kENufkzS/WpPwXswiMz5w6l9DdlaErObweJA8ZBj8QLZjUJ7rR" ..
    "sQZAHonGs4VZxTpzNEQTBaeCG0lMi/QNAWO4a517zAUnQ5T3NgrYqIiKZRdWl3y/c2xixji7vO5oRu1f6Zf1nCc0Dr4i7KSrBlAzaSVtxgVCxCcSlbjDUgfj" ..
    "awIYaJHqzyX1X2M0GQRa78TyfsYX+UxRx87Y8GYknHxX9HurFceimI+BFgRGUirhRG8vl3WM6X4Tk3UL+mLYbM3wljOwqdawie+3nQj4WVCAktS8g9RDmLOk" ..
    "v7aO9fx2cGI9Bkg0LJru0Cgm0ynPLVfQbTY2MzJcAymNRPgsJTtst6XfKTZom8pE5t6POVhqLWY2azSj9tH4eZuS+TsVC+vcVquSyTtPQKzyUP4JC4fAfreP" ..
    "tSrX72+Maqdn9egMKtu97bR4+AzyUC7+lNRoxCMzFsDdasofyfFgDTC2JTOLxzg+ZXZ+QYqGZjGVVWk9AEZFZrdeBkYBva9Klrnt1ztJlfDAAlEzAoBzqhVT" ..
    "GI/a+VO6okqjdT0uxrTSyarnhuWqsU56WnwSQkzVQU0PfczHc0n/GWQwbAZ9ATM+dAqIPyECP+jor6vGt6oUwMtCj+TrUgd/+pJNBcBDfsmCKm3DZxtxcZBx" ..
    "GYZYmk5fDkg4oJZgdj6vui6f1Cg3uc63ZSnVTHzMLL9UZO4v09FpFyOPssM7gd1pnOfHvxEJdDH2eVNKbDycfj47aKENMBmCgeLZAGsavI/KclUE7ETwrk0w" ..
    "PtpPDAiF/HCcpXyC+gLZ1+maoRn8tquKk1eeX+3iOVnRRNZ+IkClByetCkK609e2l+S3be7Ds/BVbVeO783TnBL2c6wow6fY+ySpOqjAGIwK3m1OJeISCzs+" ..
    "52BqtrCvcZlS0y81RaTS+9jlkff1R7fvr8SLFpBW20cV+iG/MLqcQuYbfdVU40WtftDoGc51hcleSRbjRf66nJ1ZKHmLufqRt8044fS8gRLtu3VIyJmHr5F7" ..
    "IxQaovynAroIojEmo3YLrk08f6ImseU7EtiNQj+nS+4wEA9jlQziE8AjwjMJmZ6S4HVT+IO7YXA2lD0jj/9SYOssoA+aujugASLOUkVXYpKEBEu3f17mtga9" ..
    "asJXMSbDDEQQEVDLUFDOBkY8CK7QmGiZzPKTZnkojpu2B+AHrYxOr4/6l8IV9dPm9ca+fxAQwdFPy6lVQGa8vegAHGPAGAmUd892zeBumtwo0EsiLixbKGAD" ..
    "dbqk/khtgdml9zaFbM3sViIWkOLgAbzkJjCyxEpdo3khPiMYq3LFV6LjmjhSJGBy9y3U+bntSbJe/7mH/XY0cm2DxkpCpB/QYT1NH9lM+JcvTJ4quI2ahBGZ" ..
    "w34rSAw/Uk1qJzpdnSmSHB4OjtWxUNIshBO5gA+6UIxzI23A6oE+xW0CsOAAcoe/c7wkVEVPU9cCT21Scobz12CeWlLjRELq7tgd+2g1V9+pievqYJc6Qv6Q" ..
    "QdfepPZm19X99td2+ggjLH8RKRAPhvLoqU7wbKHJwS6Mgv5ehl0ZiyILB341dtJ8P43lUScu55MpQ4k8e+aq6Fz+D9Kcihnasrw7i/aNCPBc3dOeMnhB9i6w" ..
    "r3J4uUGYr1sJiISUTz4R6XB7k6P9SC+pfRj/pWFUd0PwL694GhAsFSiwUzWmk4niMrOTfPkHkyJTnFA04szhU6Essc6o+C1dVszXWgUxR1yY3+39O2AE/TNw" ..
    "WEvU70btXDnKusYPqws2wC2kU8r5gV4fF2s6W0RC/ZyjplLb0iMhhMqWXmchdxltujCiB+z6On/neIMSqErKQAWCk+4zSIsXsP0E/2Cgyre99kTXNg3di7Dc" ..
    "0ysxBTZwAhYb04VbdaxWO2Rib69kc6HN7+npuGM/IVO+hZIQSmnKp9Sji3jb7AF3uwSygEmMebGPgjr+zjQ8F6SFMsjrS0oa/Q75itS5IfOhnXLm2QwyJslM" ..
    "TOxcCrDFWHfOKcuehDGHRTaWIX/zR9Y/g9GNtJWocvoqyvxIwcwLL6+Mbnp9xfd1WEWVKzVIxAayjq0/6HiAlDkrARKsZh2iOg95YwXNnv4i/y63pJCcYnIA" ..
    "gJ2P2PwIk0fGCr6yBjvWs5y8gqBhfFgbwIQmEcomiOzoQygnPpTVY+qh62azNJ6L/fjh/co4KYdfmqF/M2oZLp/yGB7bJDoVXTzDU2wlgqzzFY0MvNZMakwL" ..
    "FZo6LrHtsJKN6o6AtId/XPb+1/islo9EuYKcjZgwAABjAn9OnLLotM9rR4+4436/PJugZVq3c5r/HicI/gtz1kH//SBWwvO1PLV3/jXGVeL0QdZFNJ8wwLnI" ..
    "pceEDPa/prmQfAFIXN6g6Kzn4v90sUmq8p/8QVChTo2tZSWILzRU4vP/BjYesAMhb+RXieSG4hSioSkDxkqUSpbI67zFrqOd45vJxkXGJt2y+HMnDH+CVDED" ..
    "SGhLM08p8p6Iq8O9Ion7M8lxpqmvNsFUKX/bGBfUCq9V4vu4RVvsCpwP3pCv5dEJgl84rqlc8JSxkxAahca8EPp/dNrngxXuFMPOs34j4aZne+YoHGQVMg9k" ..
    "gxENbAp0Jxx6wNJGxcf2jw0WHxelukcsnn75FKmjphjcarvfHlBLIJ92i1nzQzES+UoROrFB26lvskmKhyC7u1GVemjIm4USc3i9xnN9HoASX7shwA2M/Blx" ..
    "kKz9W9XoTlN8UfaQRTLHngeWVOFurYprkQMcx9s/CUWj19Ixz+72YPNXyyUZ7SUKOED+cs7hgpldjksfPLOzAT0L3hrbBmLHZoj0f75484oktQrhxys46+cs" ..
    "4840Gm1RHWBnAFyADQsrWMK+I56cumod59u0SZ0w6H7IGzLdZBKusyASq3y9kbrFev6A7b2jEJkuNngKk745FaLQx8Wp5sHJfUdAEPNHF51wy0Ji3LucjpdF" ..
    "tzeIcCTDVAAjt0LauhWUNoOfJW7tLO5H/fe5cXo4E4PlYRtCTqdCYn8shDzyfatgzmLf2zBSoACtn5tnXsKN1sKGD10Fwye0KmE/3AaCZVZk7HCA50opvedn" ..
    "I7BScRso/j5h7D566dzA4CbMCWKVUgJZiS+fXixwP3YBdjUJO5ftQw2XkR6felQrDlMx6yr5lFTMbDCL7r8pOe7dsPrkaIf8ACOtDhbSDP8qm+RnyPSofCt4" ..
    "G7xoaOM4tmyo8F1aKxaG3X+0ojjZU6lNgYJU+qEnPouLHTMl/oTrwXzXWDfdT+l+y6lEQQ4oDJy9anJvZpBzVQ6NkXQ9Fjj+ENgQ8/Js9zaMzPCX1+xz51Ll" ..
    "vMUnS4s/etJnijJ9Mt6Ju5/SFHKXBJi1JArxeypZO91HSHLVjpURypN6hkaS8de9rtclze7i9fAl/0cZeSY34CuQbKGiSPSO2Nzq6H7/2U/+1EyegN3wlycL" ..
    "GaM5iUuDt/WocCdZX6FH137tKtoVOHyk7BJR896G7bbHeOifLKqL6FN5FSxKRO4fxq4tCeFvJ6zXtcxWYmS042X1H4Fkd0EYPga0ASj5YnzX2sEasZJncF0g" ..
    "k3z0hT73XZBvrxF61WDkWhlpgLz9kGJVuZeNymgAsOyAXQrSq+E3/1Gdeh/IediWwSrGw6B5V0and1bR5E68LtlvRStJojRcSZ8NIR+kIYdQxYIG5hD3Pv8F" ..
    "ZBlvu1j+p7AYzIIyHUucOCxLQLeH6jSkhWkBQgN8dycjcfOE6nqVw/RjWhq5h9Mp3/qFaOfvEuIwromPNztBfcpgVV5xgCIaq/UJKIKio+/OX77t/v1QsKT9" ..
    "04q9kUF8GweWPAsBSSdEuNyph0XUbbHLYGpR6XiojQhlinAySIBy2E9swi5S/Pzfp7sZAexgMlh25MSvGvj0rvzEqAvgQsaljeHO8lk473vs2hN+60TG4pZB" ..
    "7kPpbN4jVnUyfGbO9SJwIduegEGjNvomIVyb43LOW+1UmpOQYKDw26aAdSxlskR15KzPWdLPc9eh6uELh80hIoxsipxfUCsLOPNP6dKHdwu0VFJByw1iXjPs" ..
    "zBB8vw0f1kO2KILmJ8rOgDDO+VnEpEMv62m4bTjuXyDBzgmNSrwvk4M2Qym8t3fIBmRrPaPlMJrCT5SRb0N9KBGxs+Ddj7xBten8ro3d/9oRyymOrGSEcKlz" ..
    "UGUCRtjjWtBag+Upd036i/wJVgiBYmKS3BFV+GDUfl/bzwwBLsk1CfazN9PlGO3y7Iosx3JiHtLGYfxAI+dZLTtn6L80HzSdj7fnWiXvIATFolx6oGTycX8O" ..
    "jLKtmXyWY5OJcLnTOv3zyxbTDaeVLot8Pe3Bh3sd0Zy5Zli90YmI9i1eM865KEgT34BgFQAwGgSkX6qaDkadMVU/HoXWk4G6ScjUlLsCbCxVldrrmgKWDmwo" ..
    "MAcpd1XwaMxLm3HY1SSMOqz+lbAtUbJI71n/ioX9aKqYfokVxX+TbLphiMhOZv1eVvJBDL039uEDqA7tK6YC6qx6+tVJFcviw5yjbxLwFmictZF2s4znRbaf" ..
    "FrH7xLdbrJtEh9G1Ca3Jp7nhsA5RMtdDdrDAkJ4acDnLUCj8g2lCx8YbdSvxfAb795VWDlK6bxAy8b6FB7orpDEsZmvgtIq9sLy3SxfOrALesG+mIeI4RlfC" ..
    "l8tIYzvBI2iaZ0p897Oh5qFU+gthT6DFJTSeqBpuOwagh/qPZZdjE3ARLGJ1SvjMpMeCLPqtqphnEk1TYeB1I/VfPwsPtPBcBmccvsfnGFTO4P2yg0BMTnSY" ..
    "1Of4bC69qzXvk4NNqnHk+g4xKVc4xkEd+9WLxnzYsG+aflGR4JiAqM/D4izE4e9yzrKmiYtNDdNykB4XfKJ0u30WFkg1Q62Ecvuw6nX7vYIK7Wv1Eg6x1cZ5" ..
    "/Eu/RxmuN8uVuSBo40y6FogQM9bPBk1gXmQWtAK2Jqe1HYK7VwleUFNatbLJL3c7QVy3dSvxAfDxvxYsXbfukJycwETKX9imMWXoaGttiYCWS2GxWXdFunZZ" ..
    "SdxukrfLvwH5o0Ja+0TtH98YjVLMWkiojz9yJlhLFGDYpQ7OMloXCV7lvm9LiNhyI5775xE+TBN0jeT8dRIsh41GVovT2xvF+FZD8KrSKipZGhAj+6CyBw2A" ..
    "Vu4ILi+1IqRYAsk5Doza3znkAjoiLRtquApqUBRyiipKKft4wCEwXTzL2bjQukMjV95EaC8Qr7DFmMyQ3ku5V2sjJcW1klVgcKIlIYn8LMAZCpFKl2MAo6Yt" ..
    "knE3DxYjU/8TluWsL3BL5EFHAO6T+Lpu0tUrrXP6dojinYOHmO5SHpwI3ibM+HoyvsXnHeqsZRKHEn2Pp2h9WWj9etS1MqAk/T1zt3Lt6cqxzplCmgA2Y177" ..
    "BmdAhaGEolQ+3WM+aYfsm3ds2hgPi6RKPlePlqCNCrOCheNdK36/sIbpak9aOaVps+XlODv6i5544M9p7N2t2aknJU8aYTwxmJ7wOZ+cBi/3zr77+fktBW6i" ..
    "Wan55jxIWmNgmL+moSDwDSmbnZLRNnNd5sY83NWtHGzMMYFo7ROtH/mHY3Z/oiI8KBXTs1z2z54nnOgFfyoZWTZuKLWHJ2oYRAogwEG4xjZnkDSG+CzP85Vr" ..
    "QO1hp81ZC3XmMQqeFPUmGbvJTsucs0yTS/plJ+T9IefCZ8ekYK9O7rqgM4tkOaLP/GFRb19TpXITkxSEaBgHdmE0gcdn0C/EoV+vDZzdKcsjAn9OnLIN/FcS" ..
    "cUgbhRPoCikhrG78+LbnQXhNdGpKe0XMsxa5sv4A7WSA9gZnL3Qd1le/gAuKtQHCQxjmUfk9B2ZLC+mGH99woAmUwvcLQQ6/WNADQCG0IYhNkTx8nI9IaXXZ" ..
    "W8km0RqTKN67cYSQ7ICbs9UH4XpZb5yvXauotN1wqcCNNvSYg7cwXgkjcXQrK4On7M8b/ljlqx+4SIHRZMje06RNDk9yijC00FoGDu1/ueb6WIaYKApsnoLV" ..
    "FFCuKLnaM0Mz/UhQxXHlsU+iYlj0IHV9dnqdM/leg+wXCujsd+HcXrlBTISD368FqjN2jeja5PAgOEY69tEvpCvJ3jBBP4lr+wGreev+9CCe9D9q0oHAwCW8" ..
    "kIW9RvCLayvhFbKit8HEmbBc/UQ/1AZFlugMRtwVor0WrL4k/Ru5rI7aM909U1rUz3UWSw1tmofnC53345rOCDv8QK7omqiOZaABxCzlmT04UMYgjGyDRoD5" ..
    "PsAeMDZY0ur6YuLyDWqROKxyoLEPggeHRlpGiT/lWxT3M63YUj3wO2mYshBk7DY1VN1YqRQtye9OnjD4lflxbi1U8RH6l0CmoQALH6qPYmD12i7Gi4n/Z/dQ" ..
    "vOBFVvhQdrF4tsdv2iB34/v+PkyhfQPwieNAl6gmrxTfnMWuPsinf5PMCb1yG+aQHBcz+el1xG67T0AcxUVv9rnpmHpuIxyT6SGnehQpXD8fNj+x9PPEtBKx" ..
    "YJ8hNofEJXVikDaFkNV//h1ZlrxTqRC+dJ3KW2yahWLMejNEAuwdbB/Xe10Z7onpzea0aIsqbFHFCb2zZ2/hMVGKM5y//NNuOF7nNEfPF9YKmI+IqfzI1CN8" ..
    "SQNy8MpD+v/ck38+cgRRsK7m9Rnmn2TZowQ0Wa6ka/2qW1/aaDgT9KTa7fGCubBKBFSYMXDXiYY2OcUQNLzzVa/TECUVCbKJM7d5bFo3wGD0txLQ2CASN5Dk" ..
    "nPhDpp//3xUofoURNDa08pOn4oIcwucuk9CohXFYWfmFvdEQEKR8Wa9hyo11i9m7aYlrRREe2qMrNzoUUknlLEgXLrbdJffSEOFCEJ+8KaLimnfsrl2eLg7K" ..
    "Mn7YGyrpX4flrDZ7Vz1fz9fW2TPs+dFF1Mwi6mWc2nNoyxJ76IYxYppda5hqpjd1tt98MwJekOZi+/qHtsvFOvzm9Gflt/VsObvBHW0HEvnIrCgwkU+4Wezi" ..
    "JEH2rKkA4rsuwTa/qwomJASF6ZkzFfe7DL1cCt+DL9f7wkqw9OBGhwadDpK+vSN4nYqk8zVcFbHZg1tmlHgUGz9fo1xWmzqtKk8Awn3upLyf+4rZb+yd5jY9" ..
    "N9qnTlWCHQv5E6zZCGOwklmwezoek6ZnmjYSD5ynCR8qdyPjhlQ3xp8N0sydNECgAW7ne+ipFinYdLv2jR/qDhvTunG+q06JekLkPS6LVmAvB2abQtkKL3aj" ..
    "HdhIpOAF6bWg8MjoLyiXXhiwtXEJcuDf7ulcAT+Wp22Q3KRLub+yaCLHA6Z4BZ1yrwJHowTb35Ha+8M0yDo2KLhACrciPOsuEtxYAp16qs91tR7GyBp08F1P" ..
    "y2B99Mqz8YKgwo3a77emb//wO4ql/q3gK5OPtLeNZgS0FLD65RJUq/R8oH6AqpFM5MlQejhKneRficQB547095cu+UkLk/rRynf0/M7h5WldMHzNz5K6dDju" ..
    "aOkxXJ4zmj3DTBSH4D0cis6JfTgnOOrnxXIhzjPJ+XZjeWY2Cip9vtDIFBGMEZo3n2AUzN7QUFBEkd5LGSM3GwOhoES/qG0UkPTzLXE5UkMJTj7V3tWfAtGw" ..
    "H+r9Y1EJsavWJnb6R9cK5CXhg/ytXjZ/FIZp+odXVBFWp94jATKI5MtqFdxttvrOVsSKn31dtanXfX0cSUHkBdJlbiMEC8UbS/zNb1KWLKJ1vinR8GsR04TO" ..
    "77I3KfY1BQHdYBzfgmpSTsrXd/lLVdCCW32Hhb1rR54PnIGVpmRuCML+bQoy6gAufeBx45p8fr6uRjj0IQV0kTBDZ7OziV6EJ1lKvd94deD5CoXoldoLPE2Z" ..
    "FyENKMx7vPhr7VBAxpqN7jgmFZSbhNIrAzENanc8QaLJBQ4DVfyBOYdHEiYCmOV9kWuf+YJRMZqwzp5cBLtVFaTcVfwNwcfU/S20pH2E2GdsU+iKcdcivsDz" ..
    "cXgftp37Y3mwCXPuGcPdBOwnv4Fud85cjgAhuR/wWabcVVM7xNZr25esH9kKxOcgJkVXOmbNrtlRM1hiw0ZrhEt0DngNs8DlQuG7CtBbIoB6YAGkuukJ/78m" ..
    "ATSuQ3KZlRl0tlRrc48LNDazT+nTlkYE/kTnMS48BkGvZogIWzdqQqZRsAfDZH4+ldlpCf+aNnG/J08kmAkID3TdH9Y7Mnvmd4DEO6MOBLgUmehIIQKXuq+G" ..
    "ZmPssYC2Abl0n0vhGofWEOk/n9os0kO/Yq2BtLUe/orr9bN3jj8GssI20JgFzz6MsX4f8UvAnKQliIfLjoQiOTvdorC+GVlz/BTLU4CygaGdngkRki1g5+8X" ..
    "/6AeYhte+zVxP+YPMjR0QkBZ1ZpXOJhTM3DBYzzxO4NOzBo8KyoUbiKIQtDLFc66NfofdkxUEl0m9YD5rmmuEo5QegO6cXfSeqdvJYbjaufuHJn02hc6u8kX" ..
    "RjsNqzVTB/wKCb1aizimwoxTiuXGfB/4t4LvEj7+Ly9GFmWDAwaYOgSr5wwL5DU2Ej2q3BwMM/HFfny0HOBBRPgiO1WIGuExZQV4+XMp+NeE8/j3X4jnOlWS" ..
    "u1O28LNbujpesctSK8NgX3SqHQEHrbGDey7uPwM2lYvJX61yGoG5eGpOOe82XMVRUd6do7nKjmyWn77+9wlZa7Xfy22+wbi2ZVxUk17sPNYwi8ewou1P83uG" ..
    "SiAelE0g/tg7lT+mxoBwUkONJq+HeJqKUySd4B7j1Nf/BvLghVfTrUVGWypKLRscXG/Sdf6HAsy6WwLk80aQQAWevx693IAMyog+FwRpTprCggDJby4+Jsy7" ..
    "88i+uuKOHGk85goIjcQ9/IIdyoDZvy2bdMWO/QY2NblKQ9XxOg0bV/r3A21JBvD8Se/Otder/8oXh8HynopyHnlLL7szQ6gn0ZNmZGvPyvlOrtjpIPMNRvjn" ..
    "r1VahlXInhDioEFbNiCunK1Nv8SZRzZN2AgClJrE8MGVEkh7ffKjJF41XzYGt3lc/yj1zAkAB8sxEezY9G1blsSjWk6ifln9RZ/KbuUUegTwYhC1Tyd7L/12" ..
    "/i9zTOx+kiSOmdrLbaOySeOWC0wBpHKAiyfZR+suHN/VlzNWMO2sJeb+ljaop49qpcF/gcvZT74uSoc3vkXzDYfa2+JHdw3fSh7N7Q5/mUHdaYYXnEfcchSB" ..
    "SQ7ykRmLeHDp996W5jxIyr7LBc3E8xGv3bb0t6i358YKFG8kGx3V1PwdAMKM2ocFokd5vMrCXDbJ2uK21OsyxWqaSqmYMG7qAuO5SiJ3nNsBrRy3NtO1W+U0" ..
    "png1eyCi7PLbcbQIB/8FttkPfF7mLgT/whgoEWZe9R4xSVwgqlQqskieeY3X1ACAAaFJcDmonoWNGVS9iHuSrNb/46j4mvGMr997L+hQUAhe0GxmzJU0YUqA" ..
    "fzihJPTTwJUQ4A8/w6m6De72QBlCySLiUTz9e8Gr6a5pTqw7FgXNpIu2hkO8m0ko+cb5rg8IEeXXqiw2+Ix7jSTakwf3FZlTevQw5gb5bPwvu6ePC1GYIhc4" ..
    "CSKWZ1EJ7KkH7JTo+9wqPk+E7Zxk+JrTAlWB0BXJu8x8m7o0gJXNqYRMLhhowGAAIYXqCsdVwJnoW8PVWtx16KzZx3XA0z+ntsxyzjgPrpXtMUTG7m55V0c5" ..
    "VcMKJ01IPnJzUJ3LWUmeNJxn2Fu7FVL4hBbBwpfEMKHdfJKkNCmiJUNSlBIiYCJkLvauumvTQ5hc/3wSjLzKy5rdUji9D6EoIS7g//qc3PGs2cOEUAbMfSy7" ..
    "3UCrlLrRy2DWhZAf+25Z3EE+aG+mX8ddeVtjOMSvgkV8MbKkql7M/NJDxHNOjzrAmYkzNcukh6JgUBx53+9gC+rxf2SgwjcVVZEmJv6j4OOU0M8VTpz6Ahlz" ..
    "Gk8WXNxGFVbxazw7RVM4Hq7W88CEl2lX5hy4XJ9n7gRs+O4pgeSclaNdD5P6YplnT7YEVEVmWqoCmrfkDJl6a7Vnbub1/ixsLIxm4wUfbypCIGXNM/k5rQ+N" ..
    "AXmOLEzuX+yAz03Vkh0jAiekMSq7zSDSPLT2A0b+ZmxbNNwYmcqtZVm6tLnQCjmCkUgtFAvhBDDGStQV9HLuGEF3LUAQqPVbi2G+g8DenNQ8EExRouUKUBrH" ..
    "hENki5tfQMoqlhdR95dLUE8agxQLTd6EVy92INLL6rDc/zXBDUnSE3BJ+a2ryFOkO4qfYVSzZfMtF50SfjHihHN4CfCx4ZlQkPlM4AblhvYBlsHTvp7plczl" ..
    "Q9skT7jIDlk6YRroAm5UqugZ1FpXVhA6XK32GWVlnv1n6Fa5pYR91/q2rKx7CVvY+yitWzBiqHkMJ2g7Aq2l+YiXjpPLLncZwyd9v9jRkCyMc9ScewKdlrKK" ..
    "OFtlMF2d2rnMtUfLFb8tqB1NWpu0bE2SeRS4dY8b4k6lmWpzynYwoZoy08daJWU0FdCFpI3yxQsb1NsU/Lyc7dpJjdtgcS2g0DyIBLaQt1qIVk33JDeyBuyv" ..
    "nzCSD2fhhEN8oJzn0zcBlzIQEvrWBfcbDHEQB6rZ7TXuJlG8Ukd2fbaVCMV8Kx/AWNjphxDUg2HjLQzZpsprVIVWlDvNbkM6zEVLpsRKbO/JF/N152vwgpm0" ..
    "g55/tFYLpfcIKvPhU5vQo3snpQXTxFOOxsa2s2lAsitKairk+OH8ba+RoPEHBXhocA3TIzAD11jXHMR1OMzYz1AffefEEXavs23mHo6msJtK4TLzTso/QvFN" ..
    "m0fEUi/noduXeEkxPUOiZkhE57LLusVzNIBq2+cu+VQevxkw2M1bon0UfZdgN196BszGvEzcSakNnEkYvclUUYAhaoc81Af4SwOde97BQGvxrG47UedEXSC5" ..
    "J5F3aoFvlnpj+IDK1OEa9ZNfFtxpeqChdQEy3TVYkeltNOGjTW9UUZFiSd0eG/fDg3j6rJnfjNR/ZsKVUrCygMYLYlmiHUlYsy0eL8H1hLiBuZTn9Q+EjvN5" ..
    "+77rnNaI42X+qmzw0fj+sdAURRLxgvRS91xpmoP2vU/huozCH1OrxV9d+IFhLWMSjxyhAX3FbaTQN5xBIgMOjkyV0SLlA7jmicjr7U3SM6ICFAXWpmEcKz6x" ..
    "QLLHbrScZxGenrjPzvC39/Ir6loczLE3ftKaC6yoHHU0uC7m63oQHkrwqH4X/WZMuF+6z/CDtBs9sV5AJQ9+D6A7psE5awz5iZ/b81xJ25VRY9aX67RBPgJv" ..
    "StT0rPcNwtYZzpTL9k3Yg/j84z7z50zHfzCvAIuQjleI2+MWSdS4x8xkHZ6UyMjQWjYG8nnrfe+eBMvXbhvvc2If3lZpUi9SozkMVnqYPcZbHWZZpQMqbhwG" ..
    "Y65WgSAGMPem51dfUMVAuzPEKbUD3h967GlMOLx1IcHMEdCcWwI7uphDLJNIRRQuoeB5x1xPAt+2EEtMWjX2JrGkDKD1PsnI9ZESr4/jElLsPQJ5cLCjXxGo" ..
    "2moBdfQo0pFKyXzb036QdKeadDki2jSZvwC8mDR6GOvG6S/1KqkUVyLY9D7pS+/BQctQLGM1LYGyHLLQ3UZ1x/DhkJc0jZIUSANJqjSU7W12704IZb39+kF0" ..
    "6JSrqTcr365eHmJI7UXVxDKU+RvBf4syAyZGqrlt+3LOsG/mguGWavT8R/zpNlzPXdtSFcPs4EqrqvzDlGYpHyuSyCRiz2J+0RmhJ+Avf6F0keArPelVbU+T" ..
    "iwXG3tsA1eIfd8sMn+dCEXcT8oXVaf0++TwdK2VfbbSyL37ZcuCAZILkSKtn7TrjONOEUQR9lBVMCqBJEmQgwt4mYXwhekAHI+c2B/RjgBVsgOJAOq1DyaiI" ..
    "GC5YMvd6nsPmhqa+6TS8Ac43AvjLt9bCIGgTbWypJFX6DHzXIjQRmWwrqfEzj2kPBlNGb8SiIvH5PRUZfUXeIXYVX+u3aHb/dhzyEFFzXEeEtBWY7wI/PwR0" ..
    "77LCltpiS1CrE01RgrY6c9jEqNEo8GmqIVBujfotcHeoq4rz9iWb7WROMzu/BoyJ1L5UFntflac+oBX1bGiv5kninYSqBBctPr+vHiKeTDyCUDZjumoi2wND" ..
    "uiFjS4Ln1/FcPGxAWpzC6s8CPn4sER+ugLTlyqU39cOAnuGrWTvu7kavdA5/mpACvLgAWXVZJ5z9J6cA6v7H0kvtxakI9VYc908H7hT2GGGg3CxlkODkaJ5o" ..
    "fvVNWLI3g7ompNGRZQPys9c4wV1CjdQ+43E7s8gSymcn0jpdEbKKQvXtGmYD3CFMC3mjdnu7EQcKxGFYmD051Kr3rEXvR9rgb4dBzrr5m1eQwXuoieVhxcfX" ..
    "xgwhihWy6z6c/bYkA3dSKN2Gbmr02jg5nkhoEMEkcsNZXyIGzuX0xQkz9wIxcAD8lLx+HnW2WscVPbXflY07CRoVP9m+gqP/3u60giLclF3d7KmqTGY/GaF3" ..
    "FvnYxzTRE8tFrhL+UPRKYQrLv6/9kUlSWXk4TMHO3Pwaf3tBiK2iKu4YKee2gtWBMvVtYnW3YG0GDfAtime8zKB9T2XITiI+PyVhzV1JKVbixJ23xBmu2tWX" ..
    "7VPADb52lmMBf2rXZnZci9ciUye3RgyyUqrGUmAhCEwA2IBDBgLVP3b5jQBtax7DI2E+2LsOgl47vgH/3Ff8HeojuKfdBu9YbL2zwJrpohVhgAaJ76NXYv9H" ..
    "WUt3fI3AnuuDSXNeryNvt3CdDbZcBn8C0gUmpT/MEe2Nm2rubrZ/R65pmcVHv41QTybNYiVNAYrwCZTSnEkhH8lybJTs0X7RRcYNF5yJkDTQ+tcygFcIXKbt" ..
    "pQMU4y3908rWxyhGi4b/Y6bbk28zDVrBJSUKx5rY7QaVMGGTJEntrjjc3rfEBuHwiFcLNFIvhdNCMryKe/wk246gaqXNSYP2oR6E6HVijNGUgVrgln+tEn1a" ..
    "//6K/0iyAr1AKLK7qV9RLdBMwRBGEbeqwVPAj3++NGHHqH+tWNQWgG63XBZ0Y2rRORYScc/DIFm9jMDPdXgQIG9UwGgNT4aNZ+iuEiuXzL3utmSvS89bkfBv" ..
    "2ZTmmNLl9dU/ho6bnWzqK8kX9nSBWrKSNbaI8+RixgvjyDZ2xJZ/XLKSy5f3l98qcsn+bAEgpDKaYcVpZ5P81gHB99Kcofx/dXMsqDeoJrZKhxl/uInHg9q3" ..
    "z2PNspqCayyu+jTkx044mDyJlhTrZU35CpLpZ1n4X8Tu4Mnt2m7sKwCUt3Ciyy94Takdzmaozwoy7HX4HN62uY733yNhdGEIZCEu4Fp5a7Pj5cEzZgFP6Ktx" ..
    "h2coF/thA3Y4ZQnaWDQqeIq+jcHpNiSf5R4UU2n29M9J+ltVdNXpvZWT07lROOzZUqd4SeXyADqON8ob2Ji7Rc8/s+cgGT6s4FOpy/IIu8+zrzvYlt87m/7B" ..
    "W9ogsuh6y0oQ0vmpxfQBcySOfhX1HcaScKY3j3THmD6Nje0MrSf2GkMTAR+rHyzkQY9gTRfp/IlFKrCywKvwSXnM6HhEziXUqRyasl+snLPXSBZFHdw7xMwr" ..
    "xvbac/QJVsSairCxw+VcPnbrm87RBqxLcDNkwG8+CgvsM3LFSxwfWG83BCN4HODq2jGUNOgX0hTu2V739AgdHgWBhAEcBO/sAoHFbmBzJvOV59LIzypBrSla" ..
    "GldI7gAT3GF4a8Ig9Z6CGUtbJmzzuoUVXryOcRE6Vc8pi7oYYxH67P69rSCM9RsrwTWEnnPV4enttSKTj+F5BQtmfajFBLhMEtVIsOoGJL9yV+p6joyOTwcl" ..
    "VpLY/f1PLGuGLdB5SsOukGTJrJSV8PiWSGb9MIjH3TphZMhlAQQiTU8wmHT7dnA9Rk+jcoZW06xk+Qxjwi+LCQb+CK1v/B+W0V4mbI7uv++Kth0J/bFd95Ls" ..
    "XmraNb+tbJXWcL947+DMx8c9suaeNnJBLBxJBFBl9jVaHm6JQmqInosY7oye9DKLOSw6KjXHzA0ojhyIllZGbeuN2NAU9qVkruDaRHB6uvbN464h6CsVTOCu" ..
    "tl6Xbjb8kdsMSfnJAWGVk9evTcL/nn7HzYmwewjkPOVXw/ewgr65N0WbdGMRKteITtXh717Ep+nlKCFi1hBZawg5OS5cNOgBeP7VwgiCQbfqG2+abHxz5lXB" ..
    "Q29RRjIn4w81srtkIbBQL02NP44LtXYiQ68I3ODc1KPJbt0IYBDZNd3hjgB9BXfsQXo2I7HjtKETkcRZs2FR/JS3ys86RLyIXTJ53uLLIQobKCTbIASsSgiT" ..
    "n7oHLQfGZTOpvG8uV5RsrhBlCWXLlddHqN+to7Bs9a7AfWYyyY5t4eKt95BtrWXqRUKHdHFFeCzPLcFbn4qrzlbWO6xVMOkSam0/X4zNDtxGGxFSB54qPdsg" ..
    "gvgETgFO1dTvtmmtfFDUczxk3duQDOQ6V8/TChrHiK+z+JU7ACTxsmslnpOk8AWl+30IbcsubG43yn/Zm4+7ZHWvZTz7Xr28v0rijk3thVftiyQjvaizikaP" ..
    "hbTxpuQtXXb27RaWlMnAtqQez3QZKm54j0AABI+hq6bmW7d9wY+vrtNr4VA2Wl5T4a+T9xPsGIYbXTz3eU14XSs4F3K+SbdkHiO21f603vtXcjTaPR1ENRra" ..
    "Un+2XnfI8/sNVEJri+3YougUzyhHjraIUOf7StJv4KzW0AoR/pBj+rPEtI7dzMQcNq5us/Egp/8AlVofh3JxzRWmqnmAb3Di8VGNXnpx/G9ou3Ptevf6TEOq" ..
    "G2NK2xQWTBYpOQ65+5CgqRRa0uXgURhA8kxO6aUrZ/CnWtVo6Sl1w8odkhghOlgdWfUiR/SoIJj7p5laXMapJm3LbVqG3oI0cWWqVOdwqCecXStPLjeU8vlg" ..
    "mn+/sXJMm5Wg6Uju/Q+aj8Z/tFubAlFnwJV+8PIrgibePlv+qBHZvk8Ku/VO1FrLr7pUGUAbC5N8J+3l9t8NCzCQ2rbtsWx6QLJtx/P8kWwoReK4nwoz+pwY" ..
    "/3DBfsezj54JjKju0SPOuX/61C2jtj1D3dQV33mCsuVoHj/I5jfVB2XVAX9vkDugCQJgLU4UPUNFyIbEPAmaGmKof0ozrXAe5PvJo1bCNwJOEwCcI4dG+cgV" ..
    "x1WEslmoOul5jpbcer6kt5zJhBf8q/WBqP40Jh3m1hUGNg/emJSid8z/9NpteETOP18DWJ2HhwMiYEWH+RYA9jvJbJjCgzr27FExDXrcLIZSJ9+mEYrqW/rL" ..
    "dGEf2C4J0zbXDXHQoknvZ3EtI9BKnrHvuSWzWHyu2pBrcZtWtrmr6eydFTWNSCNkvB0l/O3alT8O+op0Qsrtk82UnL13jrOGbbZ8XegUnkOjFkgd7c9nmoUA" ..
    "BqMc72bP7qi1eqdcNIatDdbwtl/VZgdirdfUF+EEo1fYRAGR3rxhgsH6Wk80HMDPwkY1uukzxfB7ES1TIQh93sXRmgacpPb2OiHHe7zxnRI94bcqW8lr4Ucz" ..
    "uhPXxAIv7EpnC2FsYLm4TxbvWSlq4Ge8rgtpwj/OkaQglCmGeelE/iTKPxtRxJOv7FiCtSFzK2w2SW2E5ZVmMV9jvFT5rp1lhDjExeEndnNl/TEjUUvLKMRC" ..
    "zF0TgGEbvctJmzfk5RkDL19gYnx8l4Cav8VqGsSHcGwzuGeHNjnyvwsds8oeRnZk3x0LfIs6r1HQ6U7lmnOmJ9THERzsLOxqX+KrwrPeeYe/f34hWtKAhjLz" ..
    "rvVqHHSD4/4VO+t1nZQJIeX0FDU6RQPnCuAjuAdew+4uePR8TDQ76RxQoGfDq2Gp6uQMLNfbc5Ho4sc7RktD0YX2szUJrASya2O7ZR348X6rzcZ+KKmOBeuh" ..
    "AZuplsoUocrJQIhMRv6TukFMqd6mmgmS+BXGIBXn+//PLoWXSkFX1hJh50jqZM/h0SXf25pF9ik3FiXU13sEyqNDJKLK7MEcOCNKjRQ1Ie8cPUHuveII3UHC" ..
    "LHf86qu70bMULZbwKBKBOIRLE7+CQFsig346XsHauKat3rHTGp6CyG3fC3+1rDw7bk0XckbhQodIX+olSr3GE+LC/JXoInH0A6sTFkJsOiVzyjLdDgkgGzkC" ..
    "FKmW46IF8MLqNY1nEmdYBLTvcyKlYC86Moh5VJ2P58S3Jc4Z0MKwJahKHW/EmP/KlxY9uoqU5MrILhVO2xWXqT1VfkIxaxo76K8oKbsWWsjpWzutrleaSk1Y" ..
    "OIBr60oSSI2GHGAKjVTm32uzock5ST6ezSlzfITZqLuk3F/3Ap0Ptw+klocFD+czHsEiY4ZX3q9U55S2hUYkckUuzAYmp0iaRo/F2ahnE7rbpBnl3LLmEMjM" ..
    "tUkVx3qylz04g8gJcOoRwCiibHjedXrlQTKnWGAZ9G4gpwrPxXUXH6udzD7cXh4Nij2fIEnW0s+9xVjGzWZrQ7QMRGnY6E4GOmVkC+k3KLLZB6yqBYKpbeGi" ..
    "VNPsepzXB/J4hjA1PxlHK3NrI6QlgitbykHzdjBjlMmwHTrxS3Fh9wuDsFl89lnA7r2zT2/fI2WnJaH9S1Y75hppSk3IYGF6PtzoCA/5YKQv7uKMWLyT6kqO" ..
    "jwgMEuxZnFaIlKoWgDA5U80hskrpEWyjDwEqCRAff5ri3UUK5sZz+Nn4Lq29X7kEUydwxJng2OJS2bCbvrNxxUwETGZWjJXsSox9Rkxl1MMhvBMChIszgLns" ..
    "bVxXLHHF5rnnqH9dZCGUDbKMCgcjgmX1/58CeH2q2doEF5z8BLxmSHlLBPrCEYMnu+2CyQ8EWw0khUqnkB3RF3Tc0LAX92X3ULFhxMO30ygzAxB6AeURsrkY" ..
    "oKlKuQmOFPmYVGgEodqLvIVWb5LLKpKBz/Xq2basNU5A4dVHsLF2hJJaxf6z+m1AAzzw1ympWu3nHy6ogqsydge5MOgHFoKSrlfLqw4yF8fEeW8NBvGqYGAA" ..
    "s+Epo0lKaB5mQL4kejo6uIGqgxo7eylD9AONXiqcoJ5hf6zmYaE4cO7CBbb3vrx8N1e1cAhclrKjELCgTar3wCGAOwNfyC+p07BlzRZL8Bz9OsXZmPCPjd03" ..
    "2TGeiHSuSgwGE4uyVBjC2X/vnX8CnDBljNBeM75AnKp7QrHq0kPe+Z0f93bpXvpjOkeIsEToNttz49nR8MIWVUfi4YmMelxcBsaLOa+BjcdwwS53gmzVMAXr" ..
    "t5NeQ9AShQmsmvI86mg3WogA8v0+JPJuCTquwxwOedowiUuVvPUopTeWtSm7rqlqbPgjKQwohLEAgkMA8+fIV33ejfXJTEb0pfU4PWKyQuYAMyNYC7mBj+2U" ..
    "HevzGdhdph+3PEPiBrPdrnHNSLgKLu18UHH7Y9RkIQX+/CPzx944G3B9i90FsMUYMZWAxPcIyRUe/NEdIKv+jCPB+p9GIj5VHl6YHgnRZXeBidk96jDroPIN" ..
    "z5y31zOK80r4ZOG4PtNf16at1zUKtgAX7rr2ztT8/aeUo/q62PwTN+PcYma0aT0SJ4H7uWnDuW0tLTkHfTrdL9pXecINzoz3CQW0JqNEEiPNydVDOzwtArAo" ..
    "1ovaloexhh8Z4wAzBtqYgnUJDbq44q9hV1MG6ZFHzKT7e4bFCcop+dsnzCP4uYAlAjNBIJFWWaxH892DQLxv6TzIQBuhFMkVwcql+U9rw8xh/iYmNm3hRCkN" ..
    "KOV5jcAUl50GhRh0edFhIIXs11Htd2Zn6Zl16DbFejTH30YDWm6zlIBs9FSZKS7mIzcrcaPgQTmYEbU5uAOrCFqxStR63I37pbzsT5Bch9pFDaPe4cASxoYf" ..
    "BGdIz5Jt0W0nIN+3ItG3KfZU1MTt10c5UDcTzKWlycQd7Pe0UXjlSALf6FDlVqq5Tk1y4XXeDGoWSCmf57LmBu6AeutNFmSH1iMFC7QcIC3XF/jK8K65w3Cu" ..
    "FoBEM1Tw/VPGI64n1gdaQzTaFNWLZfuB3omyojb+DcTgdmZ/o1TZGltEhya/nPQyE7DsMexOmRbXjsoKcquAtX4fl9j6I6a23uBIS9T1UCUpGzoLqmfBNd4F" ..
    "bxconp7Cgon7YcphMcdz3HQ+wMRr1nXmphY+LT2Ndl+s+0UhWjCtfgRqd/+wwkDXaq8Gea7sSM+MExnTFd8jYAMNbHltcTetoz50YdU8ut9KB4a5TxVuD8wr" ..
    "JMtC540ng8QD8G9eGdPUevQCfxHoxqtYwSUdB15/9q7d+TN03nQlGLOi4w/eHoLbqAxV/0HtQ1d0WSj+L8L62kp6WRd7ev+brzxvdzQmw+/YHGoYutTa/lGk" ..
    "udsmHHqkO8gYJt4XZtJVMLtVq42jP/C/6Meqj+IGo3u+aGQuryfhymvFIY2B0ThD2hvYR1Jlcwr3ExG80UiGeqZik9ntH65VbVE1ago97Ibfkfa1gMa08lY9" ..
    "ZjSzQJqlVxsZAtgwGujrVqW7CYo9P+zcvVORQLlI6zXG/vbLKWmxj/GsRxuJ0JRKJnA7C0oeAE04S2NKXcolWjq/C3gSQsvLrnoO3dxWTT1LZZnHPheW9CRC" ..
    "LyOS9NtYArPrf9FxKOHOLbF6/PQIgBMJEokIk13fyrgar9sqWMMh4En7Hk7eRhqYZjQbneaN6r/ToIW5Y5xoyVJcdwBtHv+rDNJd8f1rlJMxxazXySqWl0bg" ..
    "xPUVBydL5/Y/ep2IMOsvO2KQzt9HlHzv4ooIX0UoIqSbqNtXID9he6iZ+iGXWo5rjp+sIU0NaMtedTrJnN100wH3dy+z99E+1qz17uRPyT9g3BXnhg4noSZF" ..
    "zBkuLW6gncraip8PwvABjyMSpwQcxHxSsuif3ZDt612THLfBFg7iM+e8Tfa75TYIYJJiPI20SYM3/j/fqie0s2XfRtRq6MAcnn/gHlbAj2Ufo67nX0U/VJyn" ..
    "1Td3UkBYcBIYRa9tTCyM/wSRcRNUa0pTvtUjvKmemnSKWFjeCdnmUkX8LGnP13NR3S0tN81+9ciTPyqlH2/cdaUkZDpUEzT1xbDGcrxBSjRu1vLQSL+FbrJe" ..
    "/U1ExrsQyRW0X3nIgGkdp+DE60uAZv8yKkr4eBpFFIQ2w0It1pQmJkEpNdXDvQC2jnkywMd3h8yy3C/W7Dh4IHtm0R0Oy+TJXf8V00I7eQDUf/J1L8WcVeBI" ..
    "HLYC527s++Lr/NLOttjw8/K4babaKwB7evS9C/rqIIRJitCHxvFrPZy0R5uDwvYAUvaa1iFBp+NJqTo8nQ7eQGIerDjDoK8DJ/7l/ECzSbSxy09OJVmU0856" ..
    "rBrPvDRDe8S8AvfiseKjQwpwQJwTljPDA2lldsF2bFeKjPIjVwyetx3ThOq0f1uqA0LSP/+WYVhefrvJru3QiLEIKBXygkLU4ikbYvYRXPoMRoWcWOPuzRJG" ..
    "9LPw2a8CVKM71LalfZzx4hDiKnUWHM/st7c5zc4k8sASqa+dszZNcWDx0xJR13w4uACYY1IRb79/CvI0jKo/Q7YesvpHwKLxP09NgrBXWl+hMBQXbUUGPozU" ..
    "ifijQHdF1XrEXgAQs/lRW9GLJSvzheDxtuDS1if+8rR1FsNTv4K+gQ2TwpIcyolZMtmYouIgC8NK/3OtipCTi8H0PoqlAtDj1LUpmLEDh/B7BSrEx+BgYfyx" ..
    "+Iymf5PWUxnc9Pmp288w23+9y2DtPhHGyqqoZpvj40YXdbHWaTSnC5OFdQf1G0jVSIJrUQyhVHhN6Y12VNgKC/fsowpAmlAZ5AyDv2lEduwwuI3GIxcwLxtI" ..
    "5H6VlADc9BAeS2vh1QamlR2eABeHyIGH8hwm4M62El1xcrA8fVci98b5NRHkLhn/fOEdiHURenb6CN/aaAsRXSdh3ehz0eyHlwSKpCSZWqysTwubpO0ldA7b" ..
    "SHcnf6h+8XPExob+2KUhoCxcTcszFNMtq/WLfPnY+AgQY8YrcZYctYSTJaYqYYQPAK5dGvF37wVsLi5GcTBleUqgxlsO2Hv97/FhyU9ls9VLa1glXwdO4E+K" ..
    "48asinWPxw5q+eBwLp+/786TOZIVPG/3JTwrXI4XGw9t3cWkOoZ8PC7/fCP163cX5YXZE21tOAEH9AklJH4VlFR+X90HL+6+LOLMeSiZfLSFBz7+39rr3D+w" ..
    "ZfAxsU5qaBXfx5gikE/mIDFioAKpdkT+lHyPS8QVMKOrNNry4YgKox9EQLWhUJoza+1XU4RQ2sy1VB3+oGrcji19NyoBT2q26uRrJiWQeG30g1c3tpl7B9ju" ..
    "Visx+h26vA28XWgNZl1hRj8iVpyj90g4MP8BTENZx40qlt77uHe4a63u9c6AsFWi8bGnJMa1Udl0kHOhlxMwbUEIizqz5vCsukyYYSTOQjfDf1izFUYIdI+K" ..
    "YRHrY/dWKo+k3Zr3mUmYxr7P1qCoYcWfSDIn9CQKPDn451yRANvfG9a5tLwwQIIWR80sAh56XeiCT7y5S0x8KgFPltjBCcIoanEUn79gcEEUpXDXkWLZU5uq" ..
    "yqymTWi9xjna9SLe9GsIQ9K0reLiOun6S9gFMbYt2XJpXWpaXeSDNPvD7Pz5l5oIH+fNJUuY9ZaCE+FpPOL2ZxMN8Kd0B4naA0gU8yzJhL8UmTzb5ostS4ba" ..
    "l/qw/NwfI58iVXnaF1Cx6h0TRh6FQLbscsren8PzLryIXCPAlRtF1/oS60zy7NIO0Fl9JLt65Qn3PFcYWSGHtgxaDwbdyLmd3YU8W7YiCw4pzOXdXS193OjY" ..
    "Q5CTMep0BjMj6s9xxLdRZOD3AmVNlyJRKavuABWIWYVpoN/6XaSvn1kpMPu/lZWKA+WoPlG0IMXcS6Zu7Z23ZVbNjPys9quCmbicJEe+WH7YVwYZyY5udMSz" ..
    "lwi1gM7bC5+7Y/iIEJETqr4KH+ydoUbI2Gx8clzLGyGT5j0WGDrceINM7qzSLK2Y1xZq6Ko5FJMzYjYCdInoTOfoNidTbdbqMgKd3WpTmLUBCm3GfCb+pzg+" ..
    "1SzRKyBh/vRHvCpxI+igOg5Duz4rB3e87awReBBBNN1m0YIabdYTy3kT5t1HSuugNcncWGXKNymUfSxGdSKXx+51Zv5ypAww+kgFM3MHAn+7P048oIgj1spK" ..
    "s86uDCE9qCtcbmu8NskrfaoIHSNw0OKyEHRIWUdRzQrg8+jKGx6Q8ftvvPyk0sQFBLFI4g6wvfk4DlQ+JuUyDRwe9CzlWFJ3pBqOO3PLYh36T+R2CSr3+qwQ" ..
    "yKoNea5f4c1xolPGWfYSapQKQvMsT4Iop7tAGXU2waSY80o4hNhLVcQ3rVbiwmwkPJdNV3Fkut6FcintiJD6zaGNwC8+jhUQwH6YePHP6z0wSQHN4CIWvP0N" ..
    "mUeKB0cO8PgMCWpBSdMFZeEuaL+mgUGjL0V6kKxP8rnJirfNHYvHWmTOUFyo7Vd+FsWnoZo2BOnkFbKyMBQ0cJxWhSOY9YzTLKlmEAY3+DuW3XIcDNLv+Iw8" ..
    "mIvCwbmylB456Uv+znOV5qUaUTFgIfFKHAdBIB9v5IxhfTIlJVXnvr1mOZMGMrMmWVY22mD7B4TXbZBKqc/4mVzgSVOV8wFkxX5s7cDoU3XZSJQVxQgLX7+L" ..
    "HCCdrYF4Gkg0m2Kxnax/OKb53y1X/eFbmrnPYyA/d//aMXRY1xuMrTkxj7UcO8Uzi8FV0eG9TYw3rbHmD+TBR1nAl76B3Ihpz7DeuuweRAIifTWMZjp9UsDt" ..
    "ScwyHUaTcPw11h39z7Yyd5bfMxU2yeuhSy6KV+6vIcSd8AAXhZt93vd+gQlg5PFjY984KR1aR9kP9196Y+Z9BeThlOx59YDPS6oyg8fuR87gc3UOjdYrUpvU" ..
    "TOCloOv5Fmx7vu4SMTzKRXelYO2/ncnTAcJup2tVldn5HHa0Jjre3rDAR8wbIupJmRMGMnxpzP2UfkKMHMEkWPqiKhRmY3wSRsAZ/cnfhipQ9xm3y92luiGD" ..
    "Ur2/lS0pRaKRTjypaBquar25sndHRc6Iz5nrZEi1RzOvJ4WyNAQU1gsrUHhdu5J4uJ5+Qbw8NX16kKKm+pOOOyNPCvHdJCl5OFBnvlz4l5Gs1PIuXNAHJJ/e" ..
    "bJ02yhKw+yEsgOth36nxZbjkvj1tNwl6dhS2ZMeLXFSYVdUsisCjllQBBwhdM2Sd86S09dQPU+Kg4RY/80L2D+b0oeSzRd6rO9rSu9zrq4vBn7APINxBbSJx" ..
    "uTT0WJwCyewQQEX4uTk5IU6KuObjc3D0LrpXtG1Nm70zwRJK448n6i2M5ddkGzN94Ob2dyixgaWlTx5Vwm9KLadjQgXndSz0IMYGRulRAgxUtvixUdx84ORP" ..
    "06XDMrQnDtRI9aH844knEGK/8QS53TuPm6UBwe4oOi81DuFPAMtRjyGs+PwHw0otd69YPns42LV4eC7NSW3j3NOYp8UFez+bxv81VcGoQHnPvRk0CmxEWZ5P" ..
    "qlUkfOVO7b80PXHZYXyH3zkZkBozNmBykseGsH5OSTAghCX55lO+RmgU4E3h18STC4XEZeB6riUk5kjJmLc9epvMeCFNsFSLJ+p6gYqC4LGY7PZjGfFr7vdA" ..
    "I14B5w+JA+0ICEBS/8n6XmJqMrhu++ML3CTDR0joBlhkxtmlX0C+9pZMunw8LCPCXqA8DZ1QPsKzyM7VM60Iv+IPPAvwNAavvbz9TW25dqQOt+hDk0sP1yeR" ..
    "Iyoej5UI9FaJwxrkqzSrDFQ5wBMoTBdOdQ7Hw6E/eT37CQAd3WUUiWuymXQItNngh2keps4EgZLSiXo8CEWeg87SgL2AnIkP5Vcgzw+HBj9VhdoMyHdVCoiZ" ..
    "OTzh9Sf77AGvp0ulX+C2Gzz+PGkH9bF1GDx93zOYR3ez2ukJvt+stN+AIpiTM7sHVwN3L348LCMO78vrzhG6+3oBA8I7jGUElQ3oZvPD1ViMHwR7s7pXsRwQ" ..
    "MjDmAvZwS1DVPsKpjWPsG+5SEk3wR6oxgPgCIcS6IkGGr+dDQ/hD8j58pYmvn5+ErkYnxZHklvujSoJ1v6gA/hRDqcVDkEy19EhR0iV7QPFIHSV75RkjAqcz" ..
    "qcYUwCNKw8jUI3fhNYXGQtJDCftmff3DGHMZzcYmcfxh7K8uHrBhPzwgjNyUR2T5SNAfXDjEKAEHtlL/2+gddIJJ12oTcjkIvfXa/ArQvoDh3zzUTnEVbDd3" ..
    "yYUCHizh4yx6LgfitUOewSgREonsQHsTm20QYgws6+EXbhBEbSFcmmVYTcLAKcSxn4DGQpGMmdhDgYpnBz+liCVCQv7pEWGQm5byyEk1OlTnMHjY0Lka0AvW" ..
    "WKZe2Svpf2rBcPb1PJDFFCCiA7FLFVuzBlFAx+1k4WjAbITcBPfRE5oZCI/EBuvPKtRUMJrC+8RnDyOSA65QiN1nyKGxJcJoqEuxaZ1cwvI5OOda1wikQlN8" ..
    "tQfFjWdqr1NGDkGmDOu0/3dfHFxejs8d8bEYfF8pAiO5/YJdIkwBC7yPiv0mp3Iz3H/F95/9ZC2W3oePIFFVtIQ2ydZLsWinnjDpEaJb+la9hH8dnRiblh2E" ..
    "q75Gjry0+owSO+jH/gOmW6u7tJjHyecQW8tV2IbF6NKAiThnL/KEYKztA8z7F76o95Mi7ylLPq8O99gY/K7jWGCg+iQJuSUGVtwOf430Cndr2nizWq+qh1Lb" ..
    "ucklrvbTurbSnuCwoCHH/3ztb+yc0ZRV30D37ufWz3/z4slMtxyEoL6IoHnpqXMgAv0xzPPkm5uNCWEHDyACjd492f3HGVWnqCj0hrzSYcdxtP0S1f9knt/T" ..
    "8rbv7rchLfkzOnMccJNrreAn2QddV5MN+JmUXcGsIO7+PcGprgadqO7V+hRRTafDlOuNzgLkN8SZ6eLBunS2J38N8rvTrmXl77M3Qud2UoPr4Q1lO5s94S0H" ..
    "oi50dRQ8fXb6s+UMRLMokQlXqC64QAOXCQpYxqQ3Dkw2Mz1f4y8jIeDwqz3zM6LpoyCHrX4dMv0GuSX1gSqfrjiIDTPXzo1dNI5BxXGpXn525TcFUdf5QLux" ..
    "Oi663dZQwtLb3M78xhsRy6pXpWviji7KEe61ZlIWMNNWBmKTWlj5Q4pE5+rvQZYhQizfSSfrwid5PW2eaNUyuRu8tbahzINyy6ILMRoLgC3z8qgQ+tftRMoc" ..
    "8p+AH+2zj8b0bqjN77y1j3T+g74vbqljgcyjHgTGoDuZ8xzELdB+ybRbGMbiz7O5y/xNrzXGML8/Kf6DYfkpr1raQj1d5sEQNw4xlEJFEl04JLFSsg60ZSlW" ..
    "kmgaoK4S252j7Lpcludpzwv6sYyOjVDrFj1Vtqlgxdt/SWl4S+GRaj95hbnDHuRO8EZOGFv8pQp8xBmkOv0/VT3XwmUguCy/31harFqX2amshL9lRzp6Jcgo" ..
    "GbnvcvNbOERBjCOGDJEn1SlH6RfpxVG+a1zqD9u9oretUNA5JB8/5N2+nSGCStejXUkTE8DRhxCGnXYV+tcENQHl/uvSh3ZobPkgpZGe5kz3F9EAfvrdwbS4" ..
    "5WKj4VYbwD/HRHZnJxjTiGHRSygVbZCZWJaJZrhg2SfKQfFd+ldnx3f3s49C+yAQOWD5w3fJo9a07hb3G6hxO0ruHtpfMqoSBbbtLbgNmvryBx5BNHTQ4Fg8" ..
    "D1QDc54NIJuzTkdnPKpp5XyHOTwxQ80wP6f0hBJwKk87Wi6WDutqVFB5wRo9jTujWqDmsYV5HMzgjod6aFvSRW2IiwW8Nc7PJuY17gMZ2keSSen/9lt7G4ri" ..
    "RQJTJ/A+hACSr573wsZZN9XkO0Kav+A01Zu0mdyOCtjen0Y+/eDbtoJ+jBokew8Yk5GiVD858p/5qKW9XsrbYSJildSPgNEaJVWwiH1dCnnGV6LDLK78Cbmn" ..
    "wDUvZQdc3siM5oYL58/Xx2XE2+ne1MxKwIwhVudzpJNjFq7HjWAP6eXpl9lfr6hLupnxjz3+7rhjeFTr+tBKrTFv2SeNKnjqmN6VxM93JDzKQA7TMkcmDQDA" ..
    "mZqe5zWLn6aQ7toGzJiyUAAJAm1nJ9X7Sp/qaYR1mrKWqOCU2z2Gr/+Q1EBALJeB4DHC4yNxshXRjClNZRkYNMFv806AiSLi5DEp7CkRyLScN2jZxLqVb8XY" ..
    "b3EhivaM6R4ENAKISy3TlnE8PEN/Al7sLTl4HB+LKyGCVE5JJNoIcp+CIMvrMdrY65FYLwIBz8/HSFn4d0e3bKiZvEYsc2aK2LIa/e6nEv5b1k+c7yHvX6zK" ..
    "Ajbc9hpFPYhCfU+SWCsWEwy8bDl0EKaPa+U88URT/pwCOdcXYIE6XhNpA6otDqMUtFnTR5X26WVM38buh/vUpXygpFWnaf2vnAh65dmrR+NFGBxux1q7E/ro" ..
    "cyLsGgudEYG4LY4jNiCuXr1mvC8JFoef2Qf1+VChUmiwmFfLv8hSFOGJ7UsNBmwSztQYW3MdafIUvvE8nhrifD79liGxjrkqDnRMDGOGGkxEeSOcIff4Si2b" ..
    "X8IXVJuy9sln8N170OX03RYJb05c1lF5Q7ceTzAQGMBv3QTr5JKBROVwnwxYlj+jQlUUNpvAPWqCpJRJ5FFyJ/hYTUU3acgg+jo6x6bz47yUf2t1d4v13NmX" ..
    "OEFSwrhw8u/jmqcgBFWABC4Sau3vrkUT5ikiKOVKZtRL74flgfTYxJ8gqpgIXAF1OUQYhOGFxcUU8/nl7nL4GzfLUFhsgDiA32kOA++FMa0q+ztOcSwS0T8T" ..
    "md9KmNrTXXMpBLEJ1eun/2iwFsAHQMSbM1tRtzrMOmtcpIhjJ0nXXiQnCg/dWDNwjjdcCnSfbLSTE4eFylxEKIZZmvdi+PzjxZui3i+qUiP9RIxdm1Fx93oU" ..
    "8MzAHMtoIACV7A1kugT1IrKQKEifFI3shxzES+kUXMy519GNb5RRz6+W9j8wD5Kko8e85ZtqErObU0DhsSXs89clSAiWX2003cE/tk7LFdJBxkBQiMVdbXWr" ..
    "7TwAw2Tyr7lwy3sqjBZ4YZRU0PHTOiXxxJFHGTSlPZOQN3hZBNm3OfwAsXVm7DbHmHqT1rg8yyuDvoBC5+J+OcMSHjR/rNvfd7iU42VoCNLPEgf79SsWXZUU" ..
    "ObaERGFovrwJP1qRv5igs+jbnbCj5rPFGnzI53lJxTfJ7mzDyO6NtVDGB0Cn/SlUqLnZseclBi11kL3ETefWyf5f5I2osnopnvsKf6H8wZ1gHM6Cx7LiguBb" ..
    "7oOTuvqARIFeJGBBrUbkr+ux9EOkZmq4uBW+uwhjhdHtelyBbPqA6UtjUrNFDpb3FoIgeKlwDj6bybKtH/JMqlAzDNcKizLSlknn7XzdFuHhWDzhepzvpIEW" ..
    "Cmx2hiaES7HmQUV+enVEJvI1C9o0J5TtOz8Hpy+6ZAfcURCOEnYm2rH8H25gDJIS+Tp8kDJB02zXM7fWVc5TSfKqx2MMCuLHd/eHgzo2mMJ6pkoB2xSZXIYl" ..
    "l4SCvNsovw7SLzwpzyVjy31nR8sRAELADIHYEtW0fg1YmqSee222hqCm3WP+ARkRwxPg2+8BOOHmieQYaOKCDPmHKNZq5+EDtplOkscbA9Vl2mQgr2DNDv3u" ..
    "7bLscN4TOe4cLP52UrbWwif8PxHnCSfJQUvd2Xstcw2CSqUePg4CPxJ0uEmisgRHOXgSDriae93XBZej/yzY61FpoIbIWrOIBtI5D8pqScmj8IOIWok786Rv" ..
    "9gDlIhW9NkcQVJlGZJHDFZ8HGCOzUqkpvtUb0RjulKPTHHNYNI4AVQEDD0uHpdbFyTyNF1H7TGfpagK8+aE8wwIUGgfpFn4xRC7fJzMKDh6zMXA8UG6Z9p/E" ..
    "Od/BcWH9dUW+9xAwBVYsLYalLTrn6aQwJSGtFDQQeNYeCTSfFN6FCyVTBZ5hlklEWo1vBx1+vtb1IyzKLtGxrqcTKQ1U5gjuTs46AhQtEPnNKOvY0IsibhEi" ..
    "jfMyA5gZ/44Tciawl8U0AIABJaoTv39+suTaK0N3/vM8xkh9aKEkgUo74YKbzJ3mKczeqWK4Vbqe6BYYEUh7suC90fxshEBGDB/XZnEwtfTO5FZVZNd6C6Kd" ..
    "T9qMOyLCpWvHivtgKivaWF+hvRVO7p2+EyEn+Ei3iJrjrUOWyo+hszj9A25TQW1xtWgt2WMReG5IxVMa42cd50IfXOo4e6KgExVjD/uizs/lwjOBgIjz3v6S" ..
    "jXIDbVRlmz4Oz7zwf8/0ss0kSD+oE/7AvklyppPITGQa5AZbsEVed3Mf/l892KO7HqyCb7NMByNxHBYjuo/dQLek78VsBXYICkvYMQ8DRlK6Ck1kYLq2cae6" ..
    "jCCCxy+jD8DpltOndAsjMvATXOY8RKW11ZlPQjm2ySrEsot8KM6HO8ogr+kW59BlPY3vlitgKY+nqQ0TG4GqXvTr2enXIf8uEgoItVnmfmLOrxkfiB6wUX0d" ..
    "NgUUo6D2+yOmkWYwlOeBfauyMl8VGaZDASq2+2MVB/kDSsObnLJITnyvXlvEMzsdI3+jPS75WUjlIqh4A5LpJPlNjeAypWV1QBwaP/XkjQyFDGBbsi7R14CW" ..
    "58dYtq3K9dGcQLbH4nfQCqW7/pxmdnKD0N6eoKzfNeNvI+icf3dyPWv/BWP0jmNXpCjS+aBif0DfkD8DCfWYm5e6rl48a4Xj4rNdKY3hC5J77tki6SvV48m0" ..
    "u0YIYAMuGJKlyQa2TzypLu/NicpUN+U9vGumSql6CDR/uVUrxbeL8QlasITboSNv8193snSfPG3g6U+z3LI6q1an410yVONcY1wUYDSZJ0c/G6sefoDucy9m" ..
    "0QFbPuRO4IQvAe5jCUAqdefGPV2fOI17GFZtc7nkI7BMHyh0wCvoPdKzO8gHe4IQ6/fHLMmyhJoNqs/LAvNJ186p1QmhlZP2gqGR8DfdSl3iqpPp/lijndSa" ..
    "Hn489qZiQIt+XDpDBHIDYEzR6MRIhlGKVAoR50aQQOL6N8phyQWCYjRtIHuBDDqt5Ylj06EaC9VMRVDumOZWuKy7MJ3SqM53sRz32hsJURFzrV26g0+RQHNP" ..
    "NN3FL+V6jSPCFzfh50wVNqU6h31ofFuHNiT0cdJd2q38peT6gJVFEMss/QfQYunaI25Rp5BUg5Ax0pOAPCpivE/+lpAUySunwRDlzUImPUt8iXEOvlworO9a" ..
    "2OCaStEMGnnkGZbvEl0BNzvkM0S0F5Rmf+rhqcNRGlit7ln2sdDoG09azP3ytJGN9MrpF1VKjEsPFEmv49Xj/gpfqSXPk1MLMq10xh7kXQv4zpxTLw11CbQS" ..
    "zYbU3sO+OSWVKrIW/cPU8U4gbH14P/4MHuqLqOrWXi4qiMB0S6FdZ3x6plYfr9IOr898w5ZN/Grd5XFowtjQnS95jiyxMu0L0z7dqb7jjilq88d4iamXoQx3" ..
    "3Hx2qyLe+1mv0FHVFLtiTL5chaKJHzRdF28T3E/ZX21a3qnO3Bevi4B3jcRkHlyA9b3NSYCs6Bv5Poif5clJsU4Hto3zSL0eOiUzlx4nz7AcaM9g9t8cTogo" ..
    "8yYxw/l3IkQ7qrPquXSgTbxH4JA6QM/22nBbpxzFdw6Q99kqkwMIN8k56WXJXGEjkAhNVAB0rnImkYu32hveY24bTKYMR0nIz9xrtMWMMbeSdswsIbtsUXLR" ..
    "97jQbrzbU7noMfVoABCPwgBOLAJcFw+x9jIAF4W2AgjcUIt9DWaxXXU60ecwlkXhRvxzwYNrWXq32A5PNuv1HR42QPYUfCox0jUdatzFMvG983lVaAKVw0qj" ..
    "2q05B3K130FJxoBk/DeL5DK7s/BCtW7jnWp5afa6qjvQtvebTfpdsRn3gItHXFWvteIJ81sG5CWqoq/T2EILxkVlVjjojg+AG4AqVtWARjY3OruJMw/NQULv" ..
    "WEjfulndw/WjTxv0JgjtCQ++1SpS6l5QNbpTlWORlY8CpjJq2J6dcREn3U9/D4EiCBmcZVe6jPv6RKQnlF9c94Xqxu1940wV5pVh4VZ+8tLpEZTaYBSt9GGG" ..
    "qQkm8NAMPcLm7XqbgovZczGPQuYGuvmKgPJXGd6VaBZ7CLo5T4d0xfyryAI06cHEAAtwl8UAp5mHUpcJ7q4h1Udfg4DgDCsthubic0nhy/8YYEZbwox+bxXy" ..
    "Y+vqftdrdQTyZNqGvFT8mGACDI663gzmb5qrDek2b7ifHOO1o67BlCj3R54DU0N6U//VXGljSUfvQSQOedIwyG16tBtTpJUaRoCgj3OZPAWpSaNoKLXJvI6j" ..
    "h0uBHcUE7z1uZGyMBxqHpam9XgtZQawIwjJZjvFVt2V4YBTAeY5McMTCzNmF2eIUgnGlQNJfSwJij5FFqSBo4tupPKM364e0AwRIM0CVyw/IDfSXF3w2XIyr" ..
    "pLORytYfCqefZ7DRKFuOET0o+ixT6936dHLn76yoHJvrjD9cnKj8l3V/52gMyC0+AKq+Va9SGmP7eL+ZAaMoLXZPZ+J4ds6f1HDWv4lDN1NZ7uf+BrJei3rB" ..
    "GHIYx58aeU0LXS/p9tm0abNJoOqqoov07WaxgJDOqPNKWwpwt5a9KzH5XJh7vby96g1nH7cmnWAbKFf0Irx8KZdQVlp8zf9wMhCkcxh1DzyzaPCSR4ClhvW9" ..
    "PmnrY1MeE1QkbxmE35GiN2NTelqLi+DtEJ/uiZyqz1VmHm4g6TXUoWtuWOxTrLNNJwO9EQqd1XCCxiiFTWUsraRmktpL1Q4eEYDf7t8TSCV72LpKn9jsA9J9" ..
    "zod66RUTGUp3B74g+XB12+bqTXdwzYVbWsEiUNRzRiOJj0LT4PZpwJmQ6pIe0DSHhkP0LMiK22OF6sMzRVJ+W/mlJ+GClha8rNoig1/EiWJnjc3gXNRaoBfr" ..
    "abiatNMjAFU5JhePC4vctLQzSEqcDQ3gqcCTZqfNApMml+Z4l8xWexf1n5XnHsyOk8b3m/R0lk0xrDeCvxbQn8dzVIOWdNE+VNANE4CfI6OB9b5nO7z/+UBj" ..
    "jjDGroiEr0bpUBvSUOVqKQP6SaUVMAs+yJRpPX2xeEdbe9ZPyJ6GAE3dA9NDWl4Jh69+9PUT8ejLCzpPDPDhwZVG8xvpROyoVKXsEaU6ILZZOjjPgVpxBL8W" ..
    "wcdSY49OzFCemhUXiE91fDRDFwBxciLHoI/cwJc4Y1PDobb6eYob9eUS6d7IjbTYNuGAu0h7Z9J3BL5DvUMfyQkhprWQf8iiJl4OylJINB4FlJJyGUTB7XuD" ..
    "uJyBKGwfxoo/bt4oDd49hvhH7mspwgwBXBJ9k4l3705Bjht+Y4V4G5hjFhICOVv2aFt4Muf4Wevkqfeob6vQvxrozNrR6It8ooBAhoEZ6fXjlRNmyyclgwXJ" ..
    "3XKXRDFyH5LSkKT2z5bP4fdsyRZlv4EtNjMUhMpQKp0IKIXw5OFeAHBJDTAvU5rsECXrBH8uv2JukHjnIHNAh1+4Zo28E7O7exTiG6oOH0xEn64x9wpyuqkg" ..
    "TjE0yeNRWo24kjIQwkmDCksTa1AVoSXBd2JH+xdwgL1kWrpy4+fbb3ql3aip0Lut3NRGg+b3KvR+1VRqD+ueOs949J00oFkhc5Icz+izZYgsF2Psnym9MjYp" ..
    "EchrhDWcY4l9dYMAcS3mTOOnF8aYA5TDB1WicEhsQPW1itJUwABHuGlwAARFr9/wniHeNCRmVVDj+p82/DQ1BiS77OAS1zymxBwt1uFy+awe2vfwBtf6bcT3" ..
    "tCMJC8MttQ4Pu/Nzwricjb07nDcIowd9AEmvnfLDq2bWHQbsTDO44yZL1CS6H2VBbWrpNgh6yJCQoE6VHbZDxmca6U5xTPPhxeMsm49KK+wlxEAc7D5oSFJP" ..
    "eLvfrqnhM46ozRiZz2dUcni8cKOV6btUttWYNzYe+uWhl5FkAJDBfgEEbbtEGcHvYJul9O5zmj/NFxR9IL/WLxLlRrhhZ5MtKQ5siJmjNjG8svdkvsXoXeq+" ..
    "+wHUY6tj00EJ/u72Vb8MklLwHxtaUB6C0luZfodC1YwH1dKMZwASS+s8ZY9vHyBfEFTwB3F7MhhigSOexv3kAWfpwP/z5uWr7dkwcriFSbnM+tz93jh1YWmE" ..
    "hRL/QbbeqKkphAhdrLJQaEtTHN6NTLUkfJEWXWxoRlmqzjGlL+YrTqE+kMFuk5mv2Bwg3kjRHimd1izacU8+2G3SqUVfzjVFpzzhOopdi+eSTd0eKaTG2KCJ" ..
    "A/Kuqj++Hap3xFFQ8HBPXlMxd06yfiew0ry+jmlNx7VmQ7OFWIErERtUOUCj03oqzeLtTzoQ6GodwvBVmrQfrEQpHwlg04C+xkdglEG/CW0rrRw47L+1qeSn" ..
    "gmzNCfzqvW2fnqoxDXvGgiE4z9IRESFPU2mf5bfTjYilM6IsRfXv8mUbZ+ma9qu3NQtpBFfF9MjWcmN9o0enQIL2aXo8HeU+3qkdtZxcq37W76C6zygZfg1N" ..
    "+LJasZO6mRqN+7BOIDVC2PkWrGawyglL3oWt7DMQp3dNOD5jR6z/1VyE5v5Y+FqP/jQBnxcrKhMNvBq/fO7SgPO+cfPmdLbo3CKby6ntgu60lwpziX1GHceg" ..
    "oKkl1eSDjBdqAGykzrkgK9tujxrVsBObmJw7JT0KaVipkV/y4w3TCVYtcCSEisO5q/gYRzeVl/K49FvWBpgKGQkaSd2ifWvZEzMZGatbT/Unw4ZJJWzsg239" ..
    "T9qYob09bjmO+rJmhU+r4qQfIymNQYyh3dP8Ya8KpLa3edVJSS97YjRJkXDI/nwoqanexMUP94O0hb4dy2jbJiPvbVzQVbC2waoUUF9dB4brs8elQqsfSkn2" ..
    "pzVyJbmVeGdnYVmg29IwLGmV/LYkQVJPoX0OBXmujEHyPlymGOp6LJkfjEW+oKVgmKTF082ZUBPyM9SyePfIj9eGdhtg/t05/WRZQpHSHCtwpyBr2Dc9FmWE" ..
    "55JriABl2XqM4LgJLU4CDcEcsA38XwvIBmhv3pxr+uXCoDjlSseLC/HFBJc+08QgIFWX1JmgYyqng8R5pDsG5SoC8RWsVBYPNrDvGssaxIrcNqIOO4G6xa+q" ..
    "pUpREJHF9IaUvYF7AYgehYu6FwNniC89u0YtbIO7nXvifZ+jkZB7MyNvXXaSsBuw/EcGxKWngfnXnnn9mH8LaS+pqbOjaOSqZoCmvH9YvLhKaMcJEd4i9B8U" ..
    "X0aoC0jTMw2U/Ls6RXBtR76DeO6tE8eyUqBG6GEnlaZ2bCsAWfcQOWUsn8ZKSXF/LFjg3a7Pm++Zhwl8aOr9UkaVI2yWCvYb1exe7N9/JXrkrxgjmPvDK6tf" ..
    "UNwql+GbBfMTDsyWaJfqBd9G46REgfEo/BuW0sJnh1KOFw+KzL1/qFqIid7IcttaDtk0MhcVqRADA8+zgUCymIRAEhcLG72XSnTadT/mJOJwsyMCIlojEbM3" ..
    "kVCDuqvQq4nVX97hc1zN92XiuqcfDKiBI086RXI5Wy0Gm+/fRO9ln6vPMiKenihgmpdMkM2yP1BvhyBCp6klz2/JK3LDeGBItgNr4XMu/EiQOtozCfuOxm6K" ..
    "+/jO8qcNGtiABtdpJObx3c2pQ408KRF8ilZ4wv0HC3T13hYL9KH4ALP15EJuWmTudVvomVt8jzbTxhiXx3L3fpEdpNmNriacKITFR63nA0vMXfhKNlm7K3E8" ..
    "DsEEXLicIi2/Dc+g6ujtAPTnBbXG/mCgGkj75GBKJz9BzUobPlWYObQKT9fuz7SYPLgpx3B3cq4oYGGXxvsEyizQQWtmJPXmjpk+0Ua4zF6+TF6SuEx+KAiW" ..
    "z2U9Z7Y2fzZdYOw01RsC0PKUIxJNBs6i0npB650uWQ5m8PTlaCST4RO4/kXFOWn+Z29vB0SVYEaf0GKBcH/ZldIDWZUIjEyww3DZO4FAR7yAyF0w6mDCP6uW" ..
    "hQUN6aWzNrYrHVfxkUxEn5IA6tp0+oymk5aYSI9zQvNXKfiknhktFXyZO+pQnWHlO4xKqqZCqu9PTgK8c6icI8l7MSsC0LKlH725zrzYo0DFYiYxgIHYXIup" ..
    "LarHaNeLknLLLwTwDywLA3cSm03d8xNMoNg7Z01Xo+S5hdTWaN8YV9pu+ezjo5ApWt+0ZBEDxAL6lUHop8zAoULwN9qGZ5HB7hWd02Y682wy2g3mL2X/qUoU" ..
    "g6+mZR9AEUgEkervqvUF2kpMQ5cKXssdnEHOHJ7RMqOfOUJmFIioJJ7MmKfrODuTSuVQUNlyP00S2VPZEMG1fYYfax7BQJBtd7EgyPuWvfZO4XUtOrHJ1s8P" ..
    "qZED/xUagzr/7VPeJaSLdIAzWiLDkoPcNKhUnxQaqMWHQKMYw7VBGIYlIaytlWsJpLD2IPZCzLUibyv5iQ6aHYQx1hMQSkXJKtZjweZMpxgPQmWlbmyJ11Gj" ..
    "8j4GxKnrFPCOGWwiVbkmeCnA7n23B5R8Ela3oSXdWg1nK8TT+98TBXWQ+CVQe2rRDHcNmg/f2quwK3UWTa6eXiXWAnOKhfynZkOIecaALDnK/Lo2r6PuEkBW" ..
    "e2VfJBPDPgtMd+xuG83IwDzD5m+EcqIvOF0dhMFypaM7LcVVnzIbbmJa7zUCvnqGSvIqTW8WFGubbVPMtchaTD3Xrf92THyQyyjQ/wlmwBADNPJYwA3U/+ax" ..
    "v8On3tXBo5MtFaGpjsWa0DDP42fKmt5NemfT2ns8t/ANo7lBOSObq1amdPkjS++2b1/3fLBh1IdyDbxPqctUIpDIvw7n98j5Nblx4UAJIbyE8qepz201zPGT" ..
    "kGmlotDTj//+WRhuzULBHkK8Qbx+qiW1xZ3jdo3lgHSqppARnv++96IewzXg5zt6Af9Ww2uIlaiKSd1cy1XnJXqyAuhNjrqsHzFavzRynDloeGNKJMXUSr9N" ..
    "E9/yNd00J/MhYmZUcc3V1wyz8vVFf+9r/LKDWh0zRO7oAh5WUiYmrKhgh9/ZvvSustvJbVpNonx84E7K1/4ALcm09EKUgE4H7/dzQFqI67HZB+hoJWNhM/KV" ..
    "xpysKqZUlWa/i6nnXjzQVtEbZ392mxFyqp+YU66QeJ5gybD/giqA8YDWHMIKpYVQhckCCbQdCJAv9u2EtVP/53hWhvTJ1nu7EkuCURK5vd/MmY05Tk5ggvEQ" ..
    "aRWtbIOIRh48501cAWfc1wPihudBQbBpUOW6ltSMzTAq/9fgxJObsaBGTxCwBzBSiWqGVuSg1GKCQBDwjf8nTzTMXT0cQoybByBnBOCZOSys0PhoSPtYeeLf" ..
    "0aZNhmqsJuG2yQLBAK0c/91Lg1/3vQq/QFXhMuWQOwSFddaQh5b5xqQhBPM3wNaDFpqN1D9Ub85ucIw6gjMnG+ksu5wgBNfxJ48mqqXN7djMQrzKOiaRj7/o" ..
    "fFObPH++CDh+RiErtSgwE7km+lhPNHFN+vD/MWJM6RxSfUEwsydJ9HB/E+wkgHlRTF5abtdCJom8x2MLOX8XvcUmxoDpsmDf2FSXYodJR0ZvJNroL2mLHFfB" ..
    "9JHINAhiZF1ZU+JT6vSWoEn90np4sTrH2LksOmQhb7dnbLu21bCiw5eaw3xBpREwwuNx49j9WOK1tsRDQZQbfCJ6ld+sNaZ1FO489CA336DQunNi/hjqeXSL" ..
    "WNrhgK9ThstHN5EdORLH7LKyihktv4khB3/Jm9OzCpUoiNlTzAwg/p1rymam/70j979+PH+kyIlYHoFSK51GIxNZKUzFu10lSNqa743A9rZtTO19FXHj6eK0" ..
    "b9VS+aOECYYLtMLWG4ofHfBB2KsYNAvoJwM3d5RACcatxWPdhismE1IdmsVaJDhw47IyuHt5uUnPARiCt0bMVWMYw9ZjTnpp8OPnCpo54VRGIEgtJOk7gj4u" ..
    "2NrFYiEI1PqjXCS2bZiq9rIBpAysdcB36rWswPMaOxKFBl+cpMWXVapTLVSifBBxNgy3rYrQdA+NNNI8YrpgoKqkKmGPxAFUhqMit7Jgo/+L41C6IVIn2f2r" ..
    "vxBmujXROLIrPShhd0G77jscs7RmuPiz6Zd4YMnoqagKJUGqG5NcZJ1dfdZqWa0BtrJHDgMquTkYxaYkl+Av/mwD8Cl3xzv1DYpfLJLy2z01TPsFhniLBMGp" ..
    "JzCT2Vu9UWm/pvewCR5mojupyjV9sbk83Kw1g1xj1en/4aYEvr1AWsXaLN/WADZePYHkY2lNPgjpqKoEbIhPXICQ1ZFVWO9AlubWbDPVLalgqYFDxzMXV3Z4" ..
    "Y5wNscsGYHB1gJxOLEqWprZrGSg1OO5VJz0f+nQ0tX63r7Zs8FqJfyNj8Zhr4yCxPYfAgJpPxTt8KTBJF/kBNDaoDCkpX6M1F8rVXWzckTo78QSSMj2LYWZt" ..
    "7HurJxZcK2SNbuAPwrQvvKRauh4CYU3OnT5RBd1BsiKcagdUI6GuWsBDH2Ovcny+kDbkJMYZ5iFk9Gm0XgqBjt3TxFnKx+PH4DhhQnvD6H+sYFzyg1Vl0j6B" ..
    "cR9wtsn4jmQEbYmZ9ShuunT4PwEKQujBDVGjD5V520OqbySnuj/i0UBdDPdOxE6EJuQnt3xhJGcw2pAJwd2fQSI5Z/FjL/khdk3IOtdXJmDLHhJ+wesckbpI" ..
    "PIZXIIl7NRwrzegEwdK1u0v0TQtKRk7ZlVCsSy9YED3qex69ewip43xto7MLujAJEgGiqnh6v2O9mULSq8mNtcFja55LlW44BHIqmRWkIZh7yL7tUrmroLQD" ..
    "ghhGpTGOTt9ZCR0UoDp95eHF2MIV+yB8YCXspJ5zN3d+QqX2IC0Fzk8QNjf7aEglMuGtPAD/7tAxGFfKwPJCcRWL6LZwbPcshM55MRHqCBnyFFI7wnID5VtK" ..
    "X3e4Sutu+2Hsnud27pKkU6Eog2rBGWzSjyhIrsh2Yx7leqt9YLh5hc2u64MPBhBNAlcjH9n0GFTgCXVSlhsaFzio9j8DM3jsR7EQG162s0iWDPxF3J5nZduL" ..
    "vnz4jhRsxM99EGZNFqtKTWWrStVZfBKWNVTwEyZRtsJG5kTiPOkDL1SKY/bzesEycbKXvt0zIC9fo1H7Q203jxlvzrVpA4EoxFYqWlzAoWPn3TFGt3OtuHR6" ..
    "qnyckno/zfFqi7SpLyff6QFnejQchqje3haxOotwIRJf2m7Io3r5WL2DwXAPdsqOeYrH21C1SvEMktAkX2hO2Y6gwPP6d6Gh1Z6Fb4S48ZsCYRYgU6zrJCad" ..
    "dGlHqRO3+7zVwVpsmsup+XSRA2ILYsogn4sgnoiUSmmKVHokNREKlffAw6kwYF7E6xwbmgSixTjlBZNG1B+2QwQJeMTrbbd4zdS6FnI+ftUYcS6LXjmvK8vc" ..
    "eT49MmA69Ws+rSoXJsdkUM5Z8QU7MCsq993vBEWZOKsoRCwWKzPQlHAzcQdqKIczn+edKnfUkGxf5eBXBtYzHAWifGyqw0cQEoId7rPHhmGTu88oO2QgTm86" ..
    "B5kOa1t51dw0jqWt/EyKkkZqodd0BOqS5JTRDb2ryo3LOyXQ9d1aylJM3y+emcQoRqcp0VBsel3cvnAbUyXxAz+Mn3S+BKGLXCm9wTB7IizST9qFCg4f28/4" ..
    "qmdw2zSW/3GdBDgGgZOHzvv95AV8tC7ztHe4Me/1fdDri4EAKy1NqCQZOyQl/Zzp4MKqG6wUMigbNEaVCwuirMjQPBXyivhmzF5fj0Def8JsY2BPh9eOh91h" ..
    "SpLUMSvGLCsZE6ZDVHq3q7gtRWLo//CO1vnHu+EwVNYCJ286y6UKtvpR2YKwrGWQh7Danjy72ZLsC/PIvvbtnmoZ+UrmBhjWcGwuUqlQMri1MJypy5JndTHf" ..
    "JPakGnzRAXq6SZlr8gWvq9zB8hgXhJoYEUfnlUZkzAfB8J7a2+OHQZXMdj2vuaJwz0EDZBSDZZ8fy6d5ZahQ3mK2bWj3IcOGg7OurDlhMaWRb8f1lLA6KBxW" ..
    "BdNI+GjWq7Df7OX4NSN19s/vEy6kw+N2ziaVZLOXamXxtWOoGsVCBqWgonxXL9/AmA9n4DVDNsYvJJGuJoGMqTOrUVdLZywz1byQOihl49a5cKmdy3ye/iuZ" ..
    "I1Z+374dmUPBcH8/v/VWMpscmR0N+TCUMN0miNe2CD11sAMXCBo5qKGmLU4yi7GqcRCjSAk1BZj2LS+XEW6+/0lIhYwhDr/tJ1GPgwj3scrIwYn6gPTFAQ3f" ..
    "nmQaN0lIIGGHmF1nNxp6fCIci7xCyvBkT9D+CzNIPPWwKbZuyO5/RD1iJxCuYvvTMaN4Kb1FSFI6ItM8BmWw16p80dZJTeX2StPonu04BlLuU6PlyGVh706o" ..
    "Pot7/ZdoOMNCQaY7VCpAYo140yZoCaw0j0vC8MXG5EggcOzHqMgZiMDa4bpuXCz6u2aUKX4XKkNoaZNaGKONARob2LCPIOjiU9QkUMh7Su2Kycn280noIMIN" ..
    "raZqHN1SJwOXrOqcI7ONgix5jTQSGcH72daG3Ye24Ikvw7lHy1EvKSpE3KYcDJm8/1nJEBNTqjTHjLAuOhGaFQ5XKDhvtTQqncM+WqibED5rtHRPKuZFCCGV" ..
    "yUv7EAL3g4INakQyaJ/ymwJpqpPvXJQM8FmnOO9paCV6YgEra8Lrcodi3YILO+1SaUKOn4Clqbosfp2VQaA/TsBfAqjz780SPkLObU5LBkHhugk6lDMMs/Ix" ..
    "nWgjAd0SWo9Gue1AGJdMBcuUfET6lfY4GYsL2K12IpKIKJuoEGq1nEAO35IaeKo4j3j0C19aQOq9AntBsbkFSsERgi4MVk3SD//RzuhvEFRmd67UwZtxv6cR" ..
    "Crsxt6FcV8b3R1Mij1mAqSJj8ma/GHj2JV2zEDxPhgk+XEQzfgZtYWJZjiCAB8PSSPMOlXdqc/UyDbiETVIF0hJoxvYxqDZIkBbsG2XAmthlDL1xsgUvtuLk" ..
    "gxOyNGNNJSYN1GerZYgfn9qI5bcZ3Rt56DVmYm8ZzaNiCofPpFRc/v2dQ2Mc1jIQu1caNcJmmZURBvuZg6/OMH5wvkhrGENwabYjbYH0n+wfVPrCq6NKCwdr" ..
    "3FTcJuSveK9xYdDmJxSk40yJpYCMerfaR88jp8iX8ppfCT1xPmqcmD+BIZXVKTNBSs8zWP+7RtBeph4g4L6g1mtcUBTF2SI0SUJ4XcdDZ2WoPn1n/daumhWc" ..
    "+v6xUuh2YlhToFvk7dVeWrhgRCm0kLeb9rYA36AkVUUgG4zM944N4GGsATSvRtp75uI8iiC85qgwwf8E/WbodZhvUdpxN+8kuirZcZA4x7SOWLYjXN71P4fM" ..
    "qs/PHWEEDDkfec3JHV8dgqWHGNL29p3SIq2gV6fKVymu9vTLD5VU6HUNnuerDLCgi/J1tcfLKne6AKRhKx5zKtfvsHejKPo5RxU26TNMCD/ZUFRwal4wGPGd" ..
    "dLmsb/uGjxhNc3ifeXBPeJrHFTRe0Zjbq1IyZF8CWt4Glk/EA9ng15EaOfIff7GlBrVzxpSWnR1hyCOd/nP68C1EP+Ve5xJevFyMRk14Eu/uZ3E7lJwuvLMY" ..
    "V5rEMuYuJG8IdHx6TVQM1PHVGn838gQ3KHUehnlhnZuQ4T4nsqXr4jSFUgVU7Hykfm+LOG10HD8L+aIRSAQg+UVsHbgvbrD4RCbtEzTD8h/GOTGaajA/6Eo9" ..
    "vnBfzi5aJJErHNyATAefvOpQzg/5WKI5mVvFeIXSJvzbGI5wMdtpEO0Q8BDg27CpBbCGxMS0yJzmeW8moJf41uuGuN1OIYj3C5c6172Bhio1k394OfQrYo9S" ..
    "iYNGBPOQA+9c3eqpRr8Eye/cYKqMmVQ3u7JzEjXXcYFQACrDibAHm75mjSkLuvICxHeHrs0lZ3nHroblQ+1V/DcZ1oSKaLs0qkCxpcnjBkod8zmafBcncq8M" ..
    "pYHQLoyx7U3uEEAHTx7OMeTsxrgLaW50j6nkni6BOo91t7/15LmXks6S6f/aKNrIIt4k4ZXuBiOLCBC5MdIMmw4lPmoNeco9OXjvUao9Zeosa7abkrLZYTZa" ..
    "G0dO6sDbCa0+oEV2lY6ZwELiFOsYeSIQC76SOut+C7kJMZdd5PAatPxy0g532SW2pamFnxrCF1zffhsN3AIhxUFL/0bz+8zAAWx7ZZ/zuppT2MGZndws6r9n" ..
    "9bh74aRDJm5Bx2TgyCYgZnaMAeA58PCEZzMrXQUs8kJTxqRWFHYT5KOL7ghRnKhw1ImGyOQDstVIQhSCXr1Wwyn1emuU32cZ9mP6GtRvh3ecxaJ4M8EJQold" ..
    "7FWkiXsB7EBpg8K1DjAF/kA3E5VMFFokUxexYmjLXsuEfrQj4cAOAQFJ5U/xquF9LI4Dn9x8TDYF9Ct4allZephT6LGMOIXh3jgS0zWC2UxmZrD1fXCI/w8W" ..
    "8UrUHooYseuXmnkgQMyVEVHqcdbI2wT2IOXnHp+cUzQs0rjXO6xDINd7T/OfXK9abVKKQhQTZH+DnOjeSaE3IKwUurwxJXHA0lqwTg+4onCvy+Xa8kHQ0TtJ" ..
    "WrynP6LIa9wNaNxqid45a6fGFb5WiXRIsOK0G5GiqUR0D+YAtmv3IX9sbJ8Qrrl4BmeqqGx1brmz+L+77LLMilzit19EJR9hqjRHVQw50oo1wNRFwMeT1T9G" ..
    "WydRdNPRE6tdb81yiWD9lE2YCxYdVl7VjnnaZNHF9jZLBIlN7zEOXvnB3mMxqPWEj17/u6Fm1fEG456X2EcfzV2H18Q00sTVBHJ4TXAgLibaHs/nhh2/Go0d" ..
    "KXVrfSsqEeqollYXU0M0X4LgzCreoTg9dPKudVoXAb6re+niSc2Q7vb9o7MloqiQlexvxGD0JEcTWka+El1/izXqO5HW8lBPqUxZ4dJZf7GrUQI1qlf2mEbc" ..
    "hOcMWUnJnAqK/gnP40Po3iqNHys4/iJi2tjYmqgItQh2CuYA8bU1KJgn9TQpuK98UIsyE3EUWqGuzIuQEUjTdQTtSlbIABWTsU0FmyRGlzM9iaPBnwNWHl2B" ..
    "ZP8BvrdXzu3vYU/NHAAo2O0+tLk41Jmwecs8BxgGZwAViQAJHwfn0tjBlMdNdnRfkbR/2sxwLFIhNTRNNfu2W263xFajbSnT0y/BopHtXtfXjnMGsuAhxAI8" ..
    "thZWzKkXeNG2uw/MNDZ+KZ7E7+Ub3R1YlLkdguNEUOIXlm3WTN+T3JgPnZqBfh3sbIjCG2xi5z/+sxKvXiu0Msc/9GLGVVsBFIi5kfQKatOf3VsEYe3EYZk1" ..
    "7oDnFYEPbIN4cou1gSSs4XIII8W+WLlWyi/hOI90rUYsfftF7o6r0JT52JaQnMsrNGN5uOaF8h1O978Xd4bdIjgQlHrgi5OuWcx43gWgmusdiIDwT/Ih7ske" ..
    "nozfxB5x+k6gfN3P9kDo0Sj3PZUKXpoWWePvJkf9130geKp4dj4PfEYkxJ4k/pKSBdwZF++Ik/o3YEWZHG44eTwQfePw/8Ed3poP5X8QViarof2+yCdVWMKN" ..
    "HiNIF8jGs9POi52TgsLzQ6Kq0wvagJnnGJw3F2Qk1hk3rVoW2TFRlrF+0J+aMOdubReL5gj0SWiylawg6q6gGGk1zHEpek9TCP7Zy+BQ4g54+kx0yThYnLWS" ..
    "jFpsfThs+7VMXn87qAAtdMiAw8q9wyRujrpe5cjapJCDnOKiLwNT8kn0x9DKOS8soKp0wTmvy12HPzfWn7fXVuoMUqK10qPbFjddRkgQ8bUq7KA5j/SRiC9k" ..
    "xUZckrznsFiQdsFCaLjULsPwNmcw+3b5SRkOyfCh+YhIcVkwn9k4YraVnLFou2hiRfr549k9402hxoMNNppzf8gmNRZdo9f2JoctNnDiJdXsJVNOKlkP8Hqm" ..
    "wva16wrg9Cq4yM6+SPC9mXDIhhnoblSCA7Ap1O2Ch5MamZJokujnpVRWa+nZRC/f0EiCyvI3y6jIcAlPp3FuV6SeCkgBf3W8SSFgG5aOGKAi/Ei7T5CIxXmm" ..
    "MS4TgId5BNBLNeZudJugn+66GKSrQ/vzW3plH4AoQHMnFLlEBuRTc1wZutmpTSe0zUf6Nxo+VgJ8OkskAM7ofLoPbAQp+CvFiJWSGzYrszYRHclbuwbH1GA7" ..
    "ccU91qtUwohsS0edDhGusJlkLXw1Wq/1161uZaaLxGAbcC/qQhUQj9h4Ihe62cPAPFTizkaNwvXW2eO33MJyHWypNzlmPHq3J9m5/QpIYg3qhrdurFaiWjhs" ..
    "u4D9Qtg7gAS5TRkSIVX6N9a4mrPafzcWmrRYcVvgScfHBUiUPUOi01TNFaOUexY2Syzri/gwosTTERXO87/Is8jnYrKxyXrQZNT22MwuWzqYZ+hZ3GinRimk" ..
    "m3IT+ZdWBtLCVcuHgkG1CBK3edID+TKx7OoTbhiPXUSdTOktZTOMqGD2gFZNgcgG3iDC+hQ5RcR7iuCvvW442xCmg3n0+laZUdQhOI66CX5+WnsY1ANV4Xl0" ..
    "289On0B3eUmmWn1CfbBB3e/G8eYejvHdvT1HcjRWs+ysuVdt6jT0FqHqkAhxjhPCq9VxW23Hip/hBBUevrtAZrMpN735wJ3U/L5LSJyawlFsIAT8/tka/1Mf" ..
    "J7akTiqsazQ/PtCUv+UlqjjYtuYTgetPOWYN30EmU1+PLMkT073b586a61CbRTUZuZw2CqlQJQhSmtlU2u39wS16eFWHM+SCc3W32FbQpL/iHgyVB6aqkwXM" ..
    "4EHM5b7yWjQmPd8w6TIbs5JeEgM5J2Y4Pw2bIb0Qp9dTDyklWEAs0PcQH97xWnq4De7Id8HD9ko0YAjmL0DCokHq+b0uIxz8vHFUtlMEo8X2Tc4hL6pOva8a" ..
    "E4EiTHpzyQIi6IJHQsz2ag0rsF3ZuDzjWpko5UxS4ryV+YW/ogAQ51euazePj+zWoR59b5GYuOcy1KXCGhOjBJIEmsIAfyrg91XYleVOLaUp75LNzc/tX2XF" ..
    "usrpmqlPQCvNzFPEZ78XTWUY/Om7T+YoofSEMsYaG+h8NzSxEyp3n2bx6yDMt+rcT3J7lTXUZxAUoGQILa7JwgwFKxt0tl4I7tcXRx0gjojrcGGZewukgxIQ" ..
    "QcUg49S4T+AkF6RPKNSF3nDPaLxlTr4pWRD7qfbohHkkQEDmqmvjL4rGZYiOWpGHcdNFahg5a8UiWT/ywjKi4Jg06LncU0Nf+2FV0sSGUDUyi4GtF9Af1Pb/" ..
    "RSDdMAyx+8CJQmO68YBLm0C7pLA6FSulFfs5ScZFTyaOGswPXSNE5oLF5mJPpSCJQBMv9g8oqlb8pmhcUT2owm6WXzuLgsh0zC+ePRbFYkAS4fwhcTAuahB/" ..
    "fwnEFpmj3rLYQXGqHDp5CkzoTgK2Dx0I+9osNZsUqDWZ9P7/ESfDvQPl/HzDusSQbkoUhLutj49WWCUhN7KjlH+TFV0CcdCZYwBfvnVg4ZPRsVn1pLUa/vah" ..
    "pLX4yBZnbsxnXZY+5IrNUQDQ/pxEcPKCTVv7Amzwkw2BmGcaAFXG1LGZbEjwc4r3T+d70+g44enRKg8d1aNflP0swlSrNHCMb4ya+yZm81yx7hfXulDiPQTq" ..
    "/dXDADbGPdAvOJLSwutd3qt7QA1GG5orhSVV4EbkbvzlCVmYtJTVJsm8fErdxXXHFQ3/BCfxmSOfBoOKcL0Atp0hIWfyW//mKM0G7zQ//S2nHBZQDRR7U2TJ" ..
    "HPzcqU12wMt22O9t/wTUGokG/ouNYY3L8Q5BHHCn70emMitZgx4OYmsUWiWx5ODBOJeZjCEHU0/iQHMNKOw0g9fUWUgmH+I25Lmfet3r5gW2whlWMvLv3yEG" ..
    "VpfKQNWTeaxr9Cb/RZ7rb5wt5kAVYGooRRh0rH/27aiTA/Xs4a6D3Tkgrta84/gbGAHzOP6qp+NBR7WjwEaCpJYuWSTSmAAAqC0fyaFIofdsEkb6KslyFcZO" ..
    "dv7RhplWXEYTwPxW0b3C8fdOxPldWyCWicOpgu8mkvD1AAJlRv4K3J1s88B14vBCJoJ2mcnmLPSVze0L3cnBqdFytoA17U11STCFCwiDuDFQMoMQ+jJ30Itz" ..
    "vD2/u4t9qbb/ilOQgPbi/DlgS+0R0Z9s5TFK9enjW0kMsvGiunIvblenFgE9r5ZJ8jVCcuNHT9J405uQ8EPRMBNip45xJ723KNcb1cNdxMiWlve2UOSLMORQ" ..
    "RP+IBCH+N3BgqK8TkGI67cAyz+OmSiXUbREqqaHT5Qva04euyZtHsvqJBi72tGTeGsTbTK/An3nnmas5qtnEpZiYnCMrYn5UhI16kuX4d0m5oPY8lEOgcKPa" ..
    "o7gFWaxgqIRkEDDA5FNsDQAeYcgBEJAkn1oKTB+NVOLV+/4Mzp7P/PFGBN+r6YRYCl6cxY5KS7VHTQXP5tV6LSPRnJN64ASu9sKTZMzojb4RVd7j/qBO10x/" ..
    "OiVgdPmi9vcQZwjyLuNaqY0FTNejtEPmMdp90g0zAcYDEV2w08KKn5OjcHCHWPaqUfFORgQtSl8K2gF5VUruxTAxdryGXxvA4GHXKLGjzMlp5Nr2HtEx9qip" ..
    "8P7ROom3+jHYXMpN1qmGzI/z9RIVGitkXg0cb4bpka9HHGE3hsgApcN3Uq0f1JTWBALE4qGiSPM1SUrsBI2ivVOJbCmtyBr0EWjQU016F1Oi0KdOJawR4or4" ..
    "aDbnUkdpyAZQScT09ZbMarsxcY7BPzufSZPvU1YSZ7+4uUPJWeuw6mT7GfhZ6E65MdgjocEoe7Ot7krx7iUq7MRmGvtnoTQxRImBpyTIWc6zfcdZ59PsGZ3j" ..
    "3N8p5RnqIZymop4mLVRGFSZ5Wo+/Wzj5xHIkzS86xPJ75OJ16z5hZo2T0OPUAhUXxscB6gVpcePSyf6ISRisG52cO5mn2Qc4Qea5VtBfzjtcFv20ZuBN00eM" ..
    "9P7QiWBOD/Zc1znJZr180eEZYr22WPsxzbgwZldp6wpNxNCGKe8evCLkl1Y0+zdIC+Ytzb58iqcrQB+vaUwuUBHaN58pn9jhDLPj1W1mjQFK8GgDE9pk6vCH" ..
    "mbJOOXArrS5p9U7AEfKXvbaTnbZB8ckgeQI1qoD3n+AIGc3Q+CE+YLJHhi/vfu7Fm4b+Vaey15yZUd02EcD2lJrn+myn5wIs9DHDZd5OK3KMHbTH8iVl3L9F" ..
    "yTu25ky0w+dfD3/EGf90+mkg0K2oCjCAPO7yIZ1bQzM9DWH3S8APQ5yxKX/e/DQtox7b+VUVKu151p58cds/qyFwshUqWrZm5gkX17ocwV3NuUAQAxA1OH2n" ..
    "MKH4ENmGmVJE/9a1aSik28F4gszN/S34A5X0EEVF4Xszv0lpl6WHICgwdKmNZDNeE4gvl1b0s9S0EDVOwfyoGNI90QDWGzGLKkhHXmQJIMNJTDHOLQmo/wjd" ..
    "Lzs6lrtQjcqY+G52KieMi0H8johKxjsMVNH7870njp0sN+H2MgYyREtVz9rh1eBre9qgxFZZK9Bm4bw5mj6xtEs2xi4p/mIVT/f5GeqEbYaeEoVk0O4jUXze" ..
    "5n466CuQa8f0opOBQ20dX2TeAKDbcKfsQnQnqN2d6j5/VDZtRAfKtMVXYY1eWAYXDTUnFQpJ87dR/8sqr9qHBN9Wg+rU8cKcH4nawDZ9X2PD9dxEHfbA5rzJ" ..
    "7AAhkCmIhhQCn0omuCPKb8TMQl1PC12T6jw78qTYzWEFPVJVSQulhdCPgmbd16aQQAtlfZNhmnoBWBc3w1IQG/GdvJ867rMuzHRXJr8GCM/tSseNj2xeC50F" ..
    "jJ47lEn7Y0EOw0fTcQ18RmO8vX0VXwKHKcVn7x02QVa1xZTxywlO4GIYbU/okQIvWgV+hzUccXlaDg89J5cQ8qk9TL6+1ZYPWn87Y8nV6wXhW+6Y7oKsUCMa" ..
    "3NAMhuhc+GV9qW3A6NdBNRaAeo1gdPZ2GSafDKzYszfLC7/QWGQnE4q3xhLwmGrLkjbwn8epu0qxAVLyJZ/kHwU9ggX/2ebVtVM+vhIPFlY9Yf3MzrnqEQwx" ..
    "kV0FO7SR7Yl7RkSuSHGP3bT5LeFhdTDwv0bP8U2BiQcVbom9dw2cuJgzSXF0gYu+NK2O9oucVHZ/Jk92x8MjBe2M5+eR0pEDr8TuKpMdkwDWyifoqYwHUt0g" ..
    "htaEKtvtLc4XTYmLW1uA5vodHSshceya0fBEQk6y2F/iv3NQpQ8TWxtKpjLDYc/X+NrUOOdZT8sRdlEhTsaB1dIlM7eR1I2LgEF+vTjV+kuyJkcy5YSXya/i" ..
    "97sjZkPmUbm0NpUB+xh7Cj2z2meEjesMRGfjirqgv7KI3bVMm3Pd3rdvbCjCiEeQ0IqpAGs0GdxdHboeCAnUdXhxYWBrwXpj8LtYTdOZ9q7h0epKx9B+YwDe" ..
    "4LfdQBIDdBwpZXiiIAFl9i7i+/JyY5z7YCQx04QAMWwDinDPkI6hhLtmaiXeU7+Asa2rUjGPBXB5pInXYoyFClW+HqLzY17iXCLbMXfK1RO9u8U5EfJ/3MK9" ..
    "tfU4ct10JhxFpdsx3wPpkfxew/Ms+aHLMqRvN7xN4sxlfPPpPUECpaUElwEHgaIVK8GggtEAtbL5eDNMPbryIx9qDoFHrI4fBvOfnVa40QKT6C6uHVG7IuLY" ..
    "s/qqKxE+sMJ8+UYDcNxLN+FPzk9KW/oN/N+zMBZiQR7XZeve3Mts8bwTzKltmbS6Rhq04yRHHANvD3njCoAjPqWLmy7Rw06hhb6EOCpYAy5cq9yjrtHdzeZz" ..
    "K4aLhu4jb7mJgfDYfrTdzXwK12A5xR4GPlUrA5aBw2sZfB9+Lbwv8NtNTBETL82PeA9tOvI1LhSHUu2EBCgC2Z8M3iDmhxExJySq3Pxx/+jJd6khU08sc9x4" ..
    "PoxTJv7ZuvazD/E8wRCf6AAo66hZ2eTsQJ/0HWseKNj9kjq+gjPqtaU/S6JxIQDu6odZr2xXdP5q50FpOTXsLLcHJhWSXShEsYj1AKuHgZxPDBNxtu/zoHlk" ..
    "YkfPWo2Zi3iyf+09AcHen82F/o/p9HW4HW6Ahz6nhhWdoArghBuRpzgfriVsGe+V0dg7wJS9wbXNiwMgdqe1dOVZwEs47em+YxABfSA1XNzNWDwyXEQGHoQs" ..
    "bUf8zsIrN83Gd19Fjw4DKDtTiqcUVsP8TRt9TvqXTuInSHc9qiiJ8Df/KQFWTBniFcWcMiQYbfHKCPkWDoYrAnAnt7KBRPm3lf1N69mxlG/W9uNtf9rpCdAL" ..
    "oFFbLk2m++4qrXb04PURgN2ckpFRdfPlmGbLh1lZcaag7+4oajcrctl3BaD8TL8VDw+edAEwx3P77XhFrojqQqqhlwSht8f9mCtvUGJzNkZ7S+5SnW/ZbiwF" ..
    "wAMp9cOe+91RLBCXgkYwV62HW73czL3Ne5jxCAclvzAQxrhuc6wQJHtzyBEIKvzNq3ENRFo6r9VxJYk+AHh5UnQZ7JdlTa+EKYJbYTMLyZRavxMzQoIJ8wzs" ..
    "nV3B7glSlsph+R2mgZwpUL6HeZ5s71WHOOLw/jEqBiziUXe86HrcbfLoHExbBu4bLc2FrtZmss3u0/sqoPSAc94RPEpeJqCW+WC7QjDBhex/iEOyUc9s0RDQ" ..
    "v9xZU/YsNTnFtDYK0HPoHSIDxr5S3FOdagTjvvxWqfAHEkBWmkqlYXeR0ffhzJGeD1uFXjnDU2DAIdNc44j+Ke9vUgt+wkFjsNnCnfikaOxHD+i46Feo+N6W" ..
    "TbiURBv3cL4sFjbYUfFW9vhhXLsj5jNYBN840SDlqXiOHlpswb/0qBiSmEWooJLMLbZAoFM7e9H3oUczDLRYah1UMISP1OdITlKMswpDamGDhuIWghvDqxeD" ..
    "GV0rCFNhfxIRjx5/RbQCpK6yjcn8Kpawj/n49y6kK8+YqV4JbE4s3ZWj5Dh39+uJns59SMSrIdeUUBWQgeHYRt6abUgPj8/djN7CdJJPwhWmeQ2wuQVXEwBj" ..
    "iFf/Q8IFoHjx9es6v1H3SCx2Lq8Ifc2FQJTKUnk7RzUU1nRYcSdwFRoy6yKuR79E7SzCKRS2H61iKRJrsZvIzQTvI1OYAC8CC7270dauDIB/BffAVatKBeyD" ..
    "QGZ2mxqeTnnfzVEk22yrzSM6fWijdb2uyHijpgY0gJe1CyBTiEx3coLMNdcLSe/22t5gw1OtAVtbHunGaSoL3H5VrqEQXB2EMfxM80r1LwVUn8Mow9lK+VFW" ..
    "kr5qRXIxWqeavrpbsjfSRXlTla27Q6sucxEn0zUzGoBZ4RHVfHRri/9NO40edy2LYvlVcJou2qbENwqcysjDj19IeTiRSCmW510CDSEg4DPI+12TUAeL4cZ3" ..
    "TfREmNas0V77NPnU5sJNd1PvLuGYrF6M4iC28Tv12dl/A1xlDAb1Q10eEY9P+VJb6tfwdR1325tNDgvXEIgSH8k+oyBrgvcUwqcKaglCRcFLP+4ouuFxo5R0" ..
    "XVdNwac+0qW6WKEAllV2FtHu5WXlEpwVhjuxjVUR+kK61LB7iiv4j4RJHC8DuBKorUA/n0/9Mr06cdWaJ4CeRibz2LSk9g5oSU/T4qVafwDCWCXF4CaPtM6D" ..
    "SHIdQicgKvihV4DamPNScaQYXWJ928g3KX6HOLTsm+dgY/fjGRC4UB6kfIjhVhx0FrVzyRo3PaMWjl5ib85CI7jBuS+p/Ih7zBjXi3QWd/ZnoB+O0nJWBEGz" ..
    "ftofEsweBWKlYlrybQMVcZ7Op3RpC+FrdcURaP2vw9yQjRKlJbtiVkMFXKkGPa+c2E0rteHEAMGmU4utYmOXwJ732GLD7PuQJNNK+QAUOgPyxjdiAXierxzc" ..
    "zSi/uXocumHHrPT9yfCpYxOhZBzovcHrwJ8DOAyC87VyR6eKSeNZnW51qN0Z+OKd9eUsMdMFzNIELfDRl44KZZ1m+bY4goeaVCEQ+CxhnuyNs2fzVAvJu5NF" ..
    "B+OjN1Pv4dlKkc6AJm1MZVrFeBMyHbMsIYu+30JpXczx8yJLBVFqjJkIBDQ9K3UQwd/t2qWjDiv65rGtj31lHZLnJUoPmVv7LBrE1zfB2FuY+vPDGSYhA1Bt" ..
    "wx0AVt+XfBfDgNeYCF3R4zICsWGY1GqO9WJ5YVujEQQ8CX3OkssbSndsmYLwAysOpn+opxM3sHN5akQdscxoesZk5OTxzSmy1OS4aILvMllBAhFDY7ntGdsM" ..
    "+THt4CGJ0RfohyjQHJMMcIagv/MO0hvNISqvZl2z8nDCqQJOyIBI+kQrW8wSUYec5YUw8laA82nx44smqKJoL/K47z4OqeVAYYDk3Z/hql6RByl9KgROG/TG" ..
    "PX3fpvnrH1L9rwJOpfeXFd1egtxSYogursuZa48knMHenRf35CPuUvfffauGwLkk9pp/E+Tp8iQpBWxaPOjaAZbynlnZ90EzhHahkTGyL2P6GoN7oxmjqD1s" ..
    "FQQ0hhxFFO5dOMEZyegYQiPWEPJsp8vdEJzS1BK/fEm5vW5ZDUGAw3ozI8qfJUCq7apNvgvVfKbSVAlrw080Yo5Sazt8Ct5LXzbGj/XXfA2NMeOEFjnQzZi3" ..
    "J1iwCeFR8FS5c2wGjjfjpFaFaA0jhu737XBFxa3CGdz63jEVxwOHe6Sz2jeYXqHOT+wUdfQuwS9YNtm99MB9aK9ostkRlpYoYV7Vrn2izDxsd42xcbZW+tNE" ..
    "y4mrzcdR0kTwWWOLZJT8/Qsst/ACYHxw53abaOWokQhq4NVskWSCDi79ajcAHU6zBHZypTGA49tooOGK6IfVFfSxA7BDQXAcFmVCcFLDCG8qHUznCIJ4d1SZ" ..
    "9B2blGY2wV9cp6IJIvX/MK636hdjTtCjEg1zODG2yPFTZYcm1kQjB24DrTRDEt2xkNvG9JzqDmt5GGtpGA9gEqR0YbAw8nPHwM9VdbpB1P8w9I1KdPL7T+rv" ..
    "bzDfOQu5EPqaWaExlQMnA/k877XEyEzMZrgtY2yZqRUhA8J0TZ8Cez8D9meDFNwvOGksdf8dyv4gNM40vzL8WTkemOR9WJg0PHn3RUlmZQfzJrvWinsahGNC" ..
    "cJQbUYvLsVitnyFZO7jigXx3fV5CASXaFXp8b48SWGOjh8/FAYYf6USNRCoSJZ7VopzSMWRHIWn/p8ATfMgo89hf2zZiL0fCJNDSqrRwWLQBUL9Em1hgudgP" ..
    "tKx6dHQm/BM5npqenCOymmJu3GEANtj5h3locp0qtxZHJlFY/Eyenf3Ig1zsczHW3M61l5aPRR3d1JacXsqx0RPCxCRE5Hh8eQPENIMdQ3mnqArbAfTM7ihp" ..
    "K7LGatWlqzKU8InxwH0d84AGO8eDP0CvPfzP+vf/t2liHrL2mqmbaIabwVHa4bPo1Uq28/Ue74qUlHyYL3zF/WG57xBFUe3F/GJBi796QJOpEqHUgJF13XlP" ..
    "yMu/XL+H9v3lfteOneoP6vuCaDLgf+G8eefxWt3yXqjJNlfNZKAOzBJ4AFfkq1IvNnC3Ei9G2h7rS38IY+rb4uiOh4tnnI0e/sH1lz9JyJmyVoYkBe1nOGmh" ..
    "YiaaR8oTe4dPYePpVq9Q5ePjWJxjq8EuetSlPYC/+w0fSVW+r/sNJUqLKK7a94QtJq4OF+fkt7W8oHtqw0woQA2n1PlZAp48QG1UItqaML7WZxP4WhAk9XVc" ..
    "5MigHcyB/5IxFsfwMcF2R7yVk3xW2nZsQnsyHxej6k+s6OOmEAaPgU3tAivZHdwZpVSw/zeDWWMg4QAXXFHRhkfsqEAbISaospFsNzc386yUAfYgeQZmWO67" ..
    "0ON976QHsa9ziR4r+RWCBcFx7ElnHb1spbWXjaSoHY8uvtflx/dT3UjqXOOZLKW5/RAe79ulRTFW6E9aBNEgU0toHHfKtFGlQQhyRuxtc9mr57UWZsS8vjuq" ..
    "BGlXmlErh8szkvMARiA5zRySHEKuEWLBlXwMPJ19BiAcUtx+9cYFTe6cNY/1FktIYuDZkfL6LY2UTTckkUXtga8sY/vNZ0RMzTSjDX6Dn2LYB4o4cui3uXK1" ..
    "vOtQj+BAq5QsWG/O9x8L8lR/TTdxrtzoTYeGZZMwmlfv7VVMRzAbFNOzoEJgSsB+hvEJ6sly8KY7rYvpqv9gB/25SRhhcT3iHhg9GUMMFLfTlXuVZzLEQnsq" ..
    "VcfiLitMWdm99erC3wtljDMV/4iUzO9m7kd2S2+aA9BmaPwj8O4de11TfrFEE/+wxS1ggNAEl3BoXI709iLA9pZOcv8x9bYjJP6ktevQbkE45pVhzooE5uHe" ..
    "6kOFG0oEQ9A5sjQOLy3EAt6Lh1ONhjWakhPLXW3FWXYRTSTWKs02jD5dg9+txOsnq3VsiPOZaKyDH8FGDDkz7HNejjc8KZmBSEZBxMQDTG3N1XTBFA2UYnLc" ..
    "5hmgAXGcOsyStJBA4EL8xwZXRdEfsmKReSkbQRszxWShQ93YmAGlCfFM0wgdt9wivoP0CNXcL6RAfKYtBsqk24jSP43wox2QWiIQXRDJ2A9aP7v4aX13cxgG" ..
    "RtoKJ9CfdMjKzNYXnJdba+yhz3sUn668CP2oPatZOIPbrQ5ehTJkPd0AkczsG4kXK+9GK1haERhFagzdswyVYD/3oHr7tt+ufwC5UwmuG6TYMqvOpULV9MFi" ..
    "rw78TTzQ2uR7mDf1odUPCNeGiogjiA/vjSe8j++oAwK7uRJaiFcaPufA8Cko4s5knRoQu5WHY5hepQWFZOnoogvu2UEJ6ECYN713LiVXbzgGXHKtrci4GaHO" ..
    "YnRAMqwY+/xLnR2VPRgHPka8/80VSyC8hdWP2wM6mI8DBv3Iio0PCLNNq62b+5baNsobLhrcYTRa6OpgFRF4OFzWz8l851VM1s01kohzazuaK7PrO/u1+C7k" ..
    "Kbptm7Hwp3ofZZ7eATndmM4RPv3QgCbp35NsJ8vVQuJdSx0QYGRhSh7mInp66fRVRKLQYz9TOSag4FFxyo/4B83G9k0FD6zFgUBlYrUYrYmUfIylmbKgXNQh" ..
    "Lqs+9iYAE9nNiKIJQXbRn97gFmSQRDwdRtSA+QbLHuS1O/mklmqD/sBCFg2lh+xJOxP6zvA2BJrNZTP4jQJ0bWfUMgo1x9lEbhYJUGSdC0g+mGx7dCM4BUCV" ..
    "50P4Dj9nKQ/vDGbyYG6ZfH3Vzq8pzzk2BJfIYo3UqqR3+cuGaoAPzI7n7nHmc9x+jEPJseXDADjkYmZ1aUL7ENyXHh9ztKJQPBQWS+5+0VbSx6bRMswczj3H" ..
    "taq55IkN1qPTqQ1ZkSs3MdE/iwVJXc4fg9Q1FSIiUDq82PMi1A5wdNE0q0e0ZJcVNfl+b8ZzLO0IiFqn27zb9gY7vQdPUCx5P35Z1ntenp8Zwn8A/M4r5cHe" ..
    "UE8/jp8yDzt5LdeWCHZiKx3yKzzu4LCq7/vuzadvaehZcNpdap9qfLSLl++2LIf9eVQylmkqzF6THRfkfXPPbKGeZzrHXCCGF/tvE+8xO2qrIhba6AxSjogL" ..
    "TRoINKpQjO82kmQaS6M5mcPJmi70+qjnFN9x621AMEzI6mnC5xeIvUx1CGh45RDGytXq6YZ3MLaOFJNatPWjN5veRaRVRWlrn5YEB9Q1uACXBFRvkfvFtwhf" ..
    "6l8gfPQm9L8MMhssB6nfnw8H2HZSjsM7guoOsWaay73wbNcJYl3lRcDgnlEsLCVepGryfwh6ViLbsmIk7aSwOhDHBzDXRnJWkf9zP4YA5hgAYvXd68VoeqQz" ..
    "LcNUyZU+xjItbeRuEcfpP/8IM8rCEyVwgoVoJX1WFwHVSAjQdHzv1un+ViR8GjAEqvsJ8Ngohc2r0Y0P7s5wK8n1wQZNRVUeXTSpJXa1zF9V8R09tjpWnlkz" ..
    "KBUlvMuJQWnJF7RnA8alE3Wmh1HLM/eApHb+4h7asN02X1uhCLCJk7F4P4EFkO98999O5A1DfFzl5Q1mzZnqA6aLwlv8sUzIHugRtxmKCy9ev0wkbWLr6F0i" ..
    "mm2iK35X7a+3OReStk+Y9NQtD6kuKToFRQvXuU0M9fxEtuIb4tQMH6QGQ82COHf75EU1si08Od4RwHPSpCagqjhR63avAQ6/InFaHiBMk8r2JKYAKGj3xYrQ" ..
    "/02BEr8eGPCL65rHxemICW8XED1hLVEo3rNhsJUlZR1OnQeAVs7gooOhE++48UsrDjbJF/P7pi5plDlbYrQfaeIiN1/7P1dS2OITaTcpE92hBKVNSaYK3UKH" ..
    "EhQ2jkWayHvNypBhfi/faLp29KMXSjFkOxS1jw8Iuy2spGc5pB7XoeLhtSYbpaw6kgAAeHKG9suU+vO+Q4PA+f1kGGkxTx13byCEweFar3qufgd3qCSjyhco" ..
    "VOtymW5NvlWfIIyx7aqZK6naD6w1YilkQzefQwLk1myEZsmVWrWy5BLBweqv8lcgZCWSTdG5GY6Z0MqZ0fbJ7j/ThhJBsTu8mmy6GLINoSwcH0eZUa7rxP6h" ..
    "T5OLl//rY2jVXaazHOYkN6QwBVBPGW8U1ds7FL8EOoAuAZG6U0wf4oam0XN81MYdWY4F7X9hVUgUzpabM1a5Suy3nWSIcJLey9srSJvuNf83+EbIzolYlkc6" ..
    "q/xgJDBD5jLfSrDCYSZhaxMIEp0jZabC6si6aMve8vc3Bi10NbXf+yON6XfkNctfI59uZi5K2Wrk57d7dw+518fMrsKYb5sDsqCjKmYeH+cczJ8Ka+0gFj03" ..
    "j2sFxX6nH7kX3GsGpMYhlrrMv83y9e54gGEMQhNkFTrEIJ6pw1+ptbSaaHImfaUnXxcKmX8FFvkQIA1HesQMew+XsZZT75s0cGeV3PsMWX2BxyeeLIsHaOYQ" ..
    "JbOW3fhDzJ/SG+GxmsmNE70FAidQ+SHJ/MbR3edphLkSBbNrvadxu2/TsR8QObaKnWPlDLFBfZbUjPptFicFGXKvrYuVaCzsKknRIslIKRTFn7OKxTlnea1Y" ..
    "LiqTEZGwFC/gc50Wv04gOxnNbsPbU04GMnfSMhLEG9qZaU0z8yNC8QvSJOe3KMCnGV4AB14C3I4Pmd7xfhzq95fdcegQUXCAQGX7VojVDUNne5eSFAyDzNYk" ..
    "80Q4Wg9GghukZOPIUY4he1RaeWTpaiLjgVb6VHg0SOFAEbbAj49dKTfadUnZ6CQS3wqwUQOzhugqw7LKBrZQCdao+40tCeQ/sg1ZQaReuLEWZH5vMoieJk/8" ..
    "oQjhIynKHOTuiNkBoTw1KwB++TbFroMutsIEwCqdUd9luF9583ifjirdVaoh2p37S5ygXbrrEHJ8oYjr7hBkWtW2KNlVPGiJWICBR/cv6arKxu85d+5KhfqP" ..
    "djtQo5O1cfn4tu+gXEfq7zX9jzS4Tue+sq+DFfyUhx1pB8gsghn0qL2Ll0hAaL9RpgfpoL+B7wQXq4FCRQxrsbwfXdUjO88D7Du18E2Pg2SgQsIrTyequyoA" ..
    "KDhWr5/2b15YwRGNuu0h7sdD3Fg1IKBZIJw/wxNYzWiHGryv54f3dr6NNb/s+dYwasYmxkJUnHeNGXIpkNtS6hkyVJjiH5OstbGdZoSGv/399UNqI/HFDOFj" ..
    "oSHZtqSqX7GJmsoJ6n1iFCGA9PQFTqlVf7c2EzTYp1mHNCThe0ZozQBoIQv9jjJfKjO5Jy1UNEqKrg3JVEponPyD6Wcx2PZsnIU6FHZtuxRF0k8bTKkhms78" ..
    "kqSy8LahRDSujfYm+gDmDUkNk6c62J2sVs7HuTLTh8HwmqsNMufK2gfNf/OG4iWjLE4G4dqt27k+YhinPsIxIPoqbiGEkuRwKe734vbRvtRHqfiefZXcH44r" ..
    "8ByV8PD/DVrxjMMRrcjKch1nesShoKKt3v1uWiB8/ZbP+s4nldNQZ5tb53EFKrVGclb/6f4XnQtuubp1cXslVqIt0zaYMuuruzJxd0ENKmMhgXWq6VZtupOa" ..
    "JDiYtLz+SpsZVE79VfhOqzdOJozD37gDbI+onjZC6U3UJ9tfFrOPHVp7OFQ3zbux7s65S2aNe/JkatF1ClP5ANdRCjDl5T5zGYpip3ySmE0+na+78LDYFmlQ" ..
    "lFn8e3XO50Ep+Z+pXqJKFoz6ncsfzjRUoPd/SB4JsgQtemalUdmkcZwt9+QtzlDkkfiQsHiaHiXXbM3CMowihU0Mll8T5XtSn53etNGfFFCBvxSUDc6Shb9h" ..
    "yoFAqqG+krE7rZ7GjV9kE2dPLzBVpPMyj+giDNCNQTdQYiRJ+IHrI/6Na4Ib8gHnhm1D+c4jrhJVJ4WDVO0NUNIEzClx3nHDW311OMHFGyOtchYIZww0OdFM" ..
    "PQlgQtkHoqZoZyayEsTl+XbACJRbR6fQ51YDb0xPAOR4dqlDYvQrWSf4qpp65acIjyZ086kJRMEKqsr0A2zp4IgnSKn18+W7HBkGJayXMRObcGvfd8hyFNmL" ..
    "lY0JnbLhZPiOMeUvv/OeEAXBoI3cZjhWt4ehRWhL9OVe6x94iaXxtX54A6SQSMTNPHJLTJwrqqAR/wkKd7YafrYaUrAinR8Tu6IMOLxtU6qO61p/AhJlUP+U" ..
    "PZ0DKIrsFc4OFyXv3O0jEkA84ndXvfMM+JCMJht5GHnOV+pSYqCZMShAGonOzwtTpgqCN1bwuTJZzD4DjeWZux9SM3zS5nK+mGTOwpz47FO7u40/LHBJtTC1" ..
    "BpjtSLKbh09OAYzMBsla7lGwj3EPXMWuijp/2b/57lYTt3vDHzYdslQejRU+9lMxfzAT7ZZjmyx+v0QUmbJzgeMw0sAWTA1navjSRX/B4BR8yfX03zOJPv2F" ..
    "b60C5ver9G9cUk+c/YbJsuOUhTy35ts6xBdfvRosoutalSE9DFPQoom+y7UMi/vUYLqYWHtrTkV5nD0sf6wQnUStXerzytd1GyD+gKVWIrJoYHehS8x0oPiy" ..
    "VwJ6q0xpHt4S89pP9+W3aFPBh7DyKh0IO6OZWLPpbghsvV8VfFLMAWODfMQ5a1aPZNyaufB7FBc4BqM0mCKRepdfLunMHMFwnPJcEroRe/Mm9VzR8+5W6Q4Z" ..
    "7D1Og1YkJuWKUvt1em3XntdXq8hfe8vMpkZBo1PyC457Is97vBdc6tIeyjuX2ysYZo7x2pGJr4MWczqTPKIMhA3BObEAT0jb7z6wBZgXIC4UD5MGZyhXYxNY" ..
    "FeZP0NK7hvNYin26aGROqQVy/v9dFux8DjTgm0TZxDCMiGkGyhKbZhKMXt1wd0/yP17FSv7/QR35vq9bTGVF9GDLpxAXKIgl8ol0k/djPBQImc4dkho8m0f4" ..
    "QzA++fhaXJriyT1kHq2B0pad3EOIrm4j9fjIh4jiW1bSgqUhYk/xBDpsigdIhj8khB2OZUll1xeEEr4pJr1kD8RVNaqtEYrhifhcUykXMYNbzPXYHydRS/LB" ..
    "VoR11LmtwX5bZM7WgZK4GRdwjG4XJRgPBTvR3638psDs5K9HLkknDfrUti032ytTo8y1vBTPDlwHnyObnFDsru5OBLSOFeMsjH/6n3GDAQXvW6di52sY59Mn" ..
    "T5ELy3WeJcdiyAAJKAAytYDT6LohMeqV07vNo21Dud7CgjdTqG2G6cf9y5ml5yqLju1Fnott8mg6ujLPpwItNBcQWZDd3xN2peYssCci8yzVnDf+SIoEodIC" ..
    "I4E2CJ1eggApykylI4RmsK3eKBt6N9k3EjM4gqAR+U+iXzINp5JqLkPvY+6PCeQX1HdHLOqhWj2PBdOirQX8FNOBaNu5j2/UdA3vWSeFieF0CsVkrV6CRhiD" ..
    "E1tpaaVRInQ+g1seHvaGiZkKE90fzkjnYeHpQVGzlMuxGzc6ymcV1IsrPlAX76s7suQSoe165zwWPRYgB9RuXFgFJ+X4BXGKzbnl7RcIWB3bzZ519QD4AMmb" ..
    "sEh8xRtWv0lbTOLXW0BUyiJ9ZOtf/7UbxTYhBZsl9HL//K6peB/6upUwJMidKI1DVpGC4LBcqGFF98pWQdFOSNLbXFS7rTuUlxw4fwPGyCTyCTTnNu0xX/oN" ..
    "fdW476JqVfILUt051EV/dMtNK+rzk4WscAsFcci8zDiV9NPfzGVamQ5PctcRdJuuBNncRqF+Q60gbQZiH6QAMW+5lPEEI5O8p6I3t/v6OTe2nrscht1e11fQ" ..
    "E9AalenbsgKXRATtIy6DBFTeEPyW+LfeceiA9FyqjYzhfhHod/GpWoGZmKQ9rDRQtPI7TQtEMZjoMxaB97GRlAYMKg4wAIirgXxpN6SUecIUNcDnDqxgZjfV" ..
    "jT0tfm6QP5IYMc6f522JnTvjV21Q45xF1eFhdJizGvMj3asYGqcvB+r4HtYsRCPRic+wUNehm6RfzCUzVn4uJ6KG5fdM+9nCdgzZVEVqFYro/Lx7P0Je+0oy" ..
    "OqHKFL/sGjByWz1C4flhjarXS70OsuWHOqqds9YWJGfZyHXud/xGVQHYniHWUagS5ijkZyNYtZLNrspHw9RXqvezk297OQEIGHq2jwBLK4834/IIyQuw7eKY" ..
    "VY5suWQCfU/68pleUaQeSNz5iiBt5I1a4n8Yy9TGAwBLtYUfTCJ2kQ2NSOBjXeISpxgo8JK0z9YLfGt75/bUVyAP/s5ayw5DLOxRYOmCJXdKs/CIUw7nx20i" ..
    "5KCpc3kYstRyQVF0z/3q+J279zwS11u3hh0elUAlu6dZpgjWmZC4wNB+woN1OWqQDKR+4EKL/PFNmgm500R5XXwMQvhu9fRvWJKe87JQcgD4ZQJP+8ThNnR8" ..
    "cNzSqNbU2+HXPsxTaQ7SYTewkoES+YZhJMEH+5APLeCB81ZTDYl0nB1+vwcqCClSJYGQ9iMNQ3wMEC2jTldEU9ex6iDl3kC9C6ATtuJ/Ci8mPZnMdG7Zrk9b" ..
    "1lKeSU1+L2S8CRcttqUCMIgumJdK+YGbC6Rhcv75Jy7DBngr51tuspY0CkPtslFAg/xTJVyMKffRfX5aa++xmA9A8HHYlwGhjZ/1qS5VDJYTk7KcQ7+R3o/x" ..
    "QIQi4xw/EmPa0E7nV9VvjIWoztl6pEmZEi2w55ZFh0qjTFvfyH9X8KS9+TwEj2THgVwiRxUy5Obwe+qzaM8qSL/+J09yVO5eCDOELf2JGRuaJLP1CO/CJlpY" ..
    "kUrY4lQpi+T+cSOBisTpyDVHruuB6Vqrhtqv6grZ8BVN6VYEsby86TLnHptpkAsXhsLDRyCfZzEXeQItRP9SRrGMzdSoYLfwYndxnSMNGfbxQuU61B2d7yOd" ..
    "Mf0R9DkjzQXGQAGdg5NUZ97AP3noIZKn//FcEw5CLK6tfuDYWLcOpUipkaEXykqG77sCHlHU5KvwoJ3336VikEVaImNxV+L0vXtB108bGFxeajM45mv5XPDr" ..
    "D6Hppg6UHbIJ3cHX+/Zl43lspFMSTyD/EG85Qq6vLUYscnVXf2owpm9PmORdGr70e+hcNJ8aFBLHAoUZu9nmrONflaKF2Q/ySFEW5dZ29rrIZzEtUtTtXRDA" ..
    "VaPRrXwxWctaoWgdqv1yKnHFSJrjGvqdy48+baCBwypTfmNsTK0Brp7DxAQn3zUt8i6ggZnHt6cxlHK5kBCgB03OCMk0Plj/Cs8WYcEmjtPoMRA/Nc2Fway3" ..
    "ZWyWI3/glvrUXqzJH1BCBn/K9c7w57HPPy4FH7FQq9r/0n14wUUMRqMYcTR5i9vbmg1caO3zJWWZIF59sn2rQRpuhGft933dR8/Dl9bGMeD25MRmprRqoXDe" ..
    "ZdcFf/SUzRSZmZp9qxY81a4W9ltpaTg9eh6grzOUQCwQXsHQWe5Ry+VPZ7N60EZ/YGDUUo/adu2/MQJHB8Zh7sRElgNXI7bmjzXTJHv7OFmJqy+zktceM2A4" ..
    "xuso/JfY1QgPlxMRuqX/cPAb9mQfF7X3SnX2ezxiJJBQJHdHLMh/iB1EJMjjMRsFHjcJb3DLoHbyRKAIpBtr3yRDhCCCdKyMCYGQcYC9tgUpzHXM6NEA97rH" ..
    "tpnk4wyJzrfORRAwfDBRFNWFPwj5GYbZlPvQA0JjypD2yVKgzYVIoZXxoeyvOsyqghRL+0U5ZuTPPjecG/uKozA7xCdSRM57iyFYM+uTx7cRNkpWy6ZF5gCy" ..
    "vD+6/uWleFbtweTbxCGu2GcFh914i1AKlBWpbaQxzOCfKMNR0RxoTBcniFLvwyt/aSU32YkDEco/DTjMOs0XQz06MckRzO+XEErzgB/7zEAAnuFAS7Rg7mGa" ..
    "j9/V/WIx6/WVCeTljS1g4dPJADfhUZBQss+ADJqVarLFob8c5tWJq26PZgUXpN0r9BF3oP5WaYIM38SpPPVz9yoND8ZeiHGZxmP5AekEit8hAdFtxW+hyEnI" ..
    "nMgVhIm3PmUB32nNrZEd6JDE66mxm3vkoNg+Uxhf3KZyVyuISpCOl1Axmr5MiImUzB/axRuYG+f0X0yNZKmy61t5KIYCWeVvPM59o7DB/wbUBBZGylfFYuQ8" ..
    "VUcRByjQZ9PDabwj60ISfsfobNkgXrbIZC9p6ideWLpN5CIlzsDnVzmxl8zIpQx4IlfSHGdNM4xll3eL7fw1m7xWPJacFukDwzV8GfUY9wugu4URLr4Nd7ZD" ..
    "yOUbx8E3DN9gvBsAzLIN6wNFdJPyyV25rkV5ZsP+WiDNScI2YBuq1wGv9s7U1f9PfPxb9fkBDuZVPEzfDhldH+YfvTuBi35uEoFGVQB7zMMDZVlpp9iMkMq/" ..
    "LBThACx2j4Em+D2afG9mf1Bn9EGmowXSFqhOFQgA8esGmcr57yHTeOqVkXyNchkUrdoDBACGPi+dqEbqqxTl4Qaw5FrteljcRexv9+biBMyOCdwtgTSlAHG+" ..
    "9r7OG7d6WTQ/chT5JrL7GTYoyqnHckiLKQSqbfXi3Yowzy2Rd6uqDCJxcrQKUfl4hjHb+utdHg7D0JoPQ1Hpn3QP77bEumw5wQiiMDiu6MWYYzpLvW9qihTO" ..
    "Fh7DkVGQp0B9WzZDyk3qPpg6MZnFaptwEwqFZvwEGpwVnPaHju1CmkjIlHNEed92WMJDeQGaKLsKMnMb5CInNBfQZvjsf7Z6cdwrt2YICcdl37GGcY+woKZo" ..
    "X7i7vvE43ZAwTvkX8pWkXLH07Z3583y2scHCSZ7WUiyw8lvCs0lFoXcZl7zrcQ7LRzUkHiEi2XR8ED4vw/y8/6WB0QhywSrf3bC+9QauuoRkal7tGSG12Lbp" ..
    "C5qofA+8e6nuF9fTfSAovU/NBbTjbUQ1TVWYry6bVnd7NALx98ensPzsIRoMZBQMuPR26eK1pwNiYIcFV29pIqJt1obDqc2VcqYN0eQTcvbt0ct+BeqD9zVy" ..
    "pwRWwn1zWUHylYFLmnNPKTh3NafOdsz/zdoM7152vSdl5iRo6cynkRFsHfmDRfnw+QjL7GzTEJd+izyYzysZiXjO6hWntl1SLPhfyHeWxzT0jxlU5Wy3wcUo" ..
    "2WlXpWC4zClfJjCzkpxSy7VOj0XlsIXk/XPOHZFvCLDa+3MxB+8wSUBPA1L1f3y1p9AlR4wCwhLgcxKwmrxi17vFLNLyQLTWnUD89BIDAuK39xPn9NdGSI2W" ..
    "aU+KSeXLBG1lBe2dHByKQ5d7jC2waahHsiE3v15iIZtCl3450YIYQ/rp2wwJxHHC+jCBHEGtQisHUDtkyj7sSsAB/0eOiY/NNUf9q8D1u50PchF6N/qW4d+o" ..
    "9Xer48QtPO9hnQimdGObIRvyzrOV+o0eaJ0tgnU/Z8ApjbB6P3bhen4h6FmqQC3hz9V/0aSJiTFmpf6knri8hTLagjgowY0OGBbC6HdXaLM8KQnj6LgiU57O" ..
    "syRPT6aMN40MhhEy/UDXhgx9Bi3JDY+HX7SJCDeujOVk6WCFLy5Kb//2a2oZKu/0B0lY9+ewSwPMRNSLqpicTnGzI76m7xsLMgQPu/OdYFKaT6q18+hRA12b" ..
    "w3qw3RIhIVezjpTbGsErxrAATw4T7idkA+r1VGIc+/OMKQmGxyUhwMKgT6L2LDtBdBYlDXZqj3gEIgGpcZMmD3DblL+hmdWvQuBsOcIKgdJ2YlAiCnkwjri6" ..
    "Rlw/aF+sT8araU0suJ1u5zwzzMexjYwXkG08e25imX209VslTbd5XLd6qCwuLIQPHernkJsFiXi+XYg9g2tp1PYgmBuD+sjlr2H/OMQ01qojMMbuSCkZi7wf" ..
    "7/KtrzoYDfs6MFu4IorpFCYMhb3U+lKlhk3N7YrmQyA3Cxnt23NEyh2CASEjIGse2Gb/i24rce5BguyiUAltxuWh2pcNm63XdAKXZIYs1jsm/E3KQXyWLHHR" ..
    "h0pNj2lrYfyks4U50HNlXBDLRgUiHNleXcf8SWHgdn0SWGb+mudKETnz2t7h7WEa4EVOOCp3vSOv8pQB5pv7bEhnwESTsAIrRMNGNYqTqnwY4buv4r3VubJr" ..
    "tK+A6P/EQp96jvgM3yS9eGMMxEZv5LDmZSVc3cNV/xc/SG8jjeD0FOvODORVoJ3zFJCyOwvmY252yY8cA6R8n03BthKsKg1qUvpOBCw+onMHpxNCkxuKnO39" ..
    "N9jkcRXpEb6E22JS9i9PckX+UFjia2EPCSePdTR05nL1fhEhZo9t1Tg2O3m/EB8QCdsxJWblhz4MJDximxDplb3olEYAqYBs7LjD6U5YAAuiDWYJ2mEkVARd" ..
    "ypjQv4v4VxCgX/2BzAAn//5p7i9BlcLJu2lGgHzEGxZ7ghvIPPcnNKB+urxJznOT8eTMt1MK69MCRL5LoknzAb0UnCcfNvdVZRoR94fhUi/stYU5v39bfa3G" ..
    "L6L6C4tTOmqA3Q1nn+nr0ug/KMxWqFZzo7Fkny/lr7k+3qjym7CXboffXbhBnQplCyqjQMGl6+RIc6ucjwUXlGqDQDz06USXT22UMAiwzrq2IPdv+MMcLnJu" ..
    "nk1i/k7ywop3ZB2BqbT+i2KtnfAiymmR+sDdePoCD9alC9IvSaXs9VfRfD6zEZ78GD2KngXDxFSYzchSeElj7I4RNENcPYYyDJqNyAJ7eaM5eBeDIh3wkjci" ..
    "yV78+Qnrr8TEbnzaVhKOnfabgnYrkmC9HalMBbIhR4/4Kp40c0ci//UOXjO8gepQF2bZg5yqMcXbDOJJMoDJ4yssFRjxG94Yc4s4YgzLptSrGowu3CnkFwjQ" ..
    "Jv07Pn+1l63tGEGoxxtnMPtiQb/0j2nMbUOh/Ewr2KvmhkpUXuHJ7ROflMMo/PCHSJuXGngLYuoTT5fW+FmYB5VnrP8q34pbtDPoIJ0adCv5/DCLvEt23qAp" ..
    "sX2pUP5CWYuOEwEG6A6eqSVc2mXccnzVtNtClNCrdVH8Lu6pogYfzExPux44hyqbm62URO3CjTqAQ4NwIFcv1Okc0TFebqzjn6xAsYY4lKV/IebWYxOBaZCx" ..
    "zS3rDEgXlQZshF+KmWAB9BVjiO2YBpTU9CNwqf7SMUKqyKFS1kd0DWFJ/9bQ6XTqtqwq/9mgZuDisc65NurHCbsduE8T2j9lNIjcFCuCmRSYH3xhBJbSlNb5" ..
    "EEDNHGGfqCA2CuFmkacCdmgDI5LSwyJflRDW5vqVr7coklSRaiGflq4OB/MDCZOt0Dx6kvmxIQUFwM8bpnU/njTFA2SbZ5/2R1E/DBTXZms3ru1Q8C23tyJl" ..
    "dvSxE7rZRghbS9IcRKzdsWijppmJGEHDn7yR3eNxadS5OXymGpX3L6iMMDKaiZjzX/0Pf66yYYUVKvCO3FgmblWwW5JUhxyVHANQHx/bdovzq60lyF2Q61L/" ..
    "Djkqah6ak2ncgfaiHeYIDVkY3zYbATF/86nPJPqysSGru5G3OpTkyyyVufMtyRD8+IkLfJTJU50C/rc+PXMUCDYa1D2n48r8Bjr0I1/+mchESbuK6pIxuJus" ..
    "7AX3CXNWCKv03U5osk2eCa7pCdo3yW4T1QZWlubmm6uE8uoOI+ibMN7Kul5bjmI3O8QYU/TB65lJ3wS3vIKK0ujwhSB8Z33Ynp0fFH5JdjhkttkeOBjN80fV" ..
    "iko64PJnUmFy2YoD8sdr4eKJruA2fWG36N6PVUfABp6RwHI4nr3Man8DZhb9Qs99nh6yJ5/ZAwOuGF1JY2i8sckTcR2jVC1bRDaclpBOKh8+tPZsD+hkr2gA" ..
    "UYutRLKs9m2BMy/zvQ0LEiGGypJ8Bvw6MOLXtu6CxSZ9ZpyGm7IGW9HNnWSP8cs7YIbb648zYbqJlbsXOomV2R0ss8FJwNknqHaU1hKePM1b/KKiXqqcEKch" ..
    "hKOq0wxbbyOZ4xQNlvhSLrSZXBK4MTpAqQlxzuqHjXshjDAuBVpJvfH8exlqtfrGCqPDx0lDArmg0oB/n0n/iHYTkAd2Orl94bRXZHvPdN2uW4BJ+FLicYbI" ..
    "LLkTluANxt8ZX7Xr+SSwqBguAhSXIHTGi/jGdcyWzF/T5RHWsN5wJsazOD/nCbkCxEghRthbTWfCOXJ15bWGC5HZD2H5BpK3O83rRmjH55tgu8E+tQbZBMMx" ..
    "nc0kJCNv+WzXSIQzV7513yTlXDyajewowzDSVoU7CnNGNgMWDa8c5CW7muFR0IdGxLGbGFEPrpXT4jjJ5PeGIxOo72BlhhckZTuuPw2vJMdSjMAyBpaLkPLA" ..
    "zNliVnSd3hpn5Z95rN52wU7dqP3hdgOh33N4j5sHnQfq8K+y5cBjDuIxA+1Rl5JFULxKw1sAivQFwAxZhafEf4eA4rg7dNUTeyhdU86DnH0pQ03kuG4jacFT" ..
    "k4JyF0ORHvSR7A0xlCUGkxOIJ/Z9afHj3rCFy+GILk0Ie1Hk2Wrw2Qva/VqFUjHXKgDWAC49brNWw+Q0NcC0CRNhopYfArkH1UVC8dSuFhxin2IuBm1XIQSD" ..
    "fvssLfNEp7/uFyG26Nq1Csmr1/efLstCckm2NuHq+M8U85Ka3pAk0puplPWseL9oipqaqA0T2myoUWhBhiXIowNVjNUctdoN/of5O0AIDRYsY7HOoa+ndbWO" ..
    "PN9VbBTJkPyHroR5EwObUGJei9UGFJFklFApSYFuUWWQS9cYnlVWKhi/b6/L/LHJ+O4Ob0veRl7oxxBvEkfflFpD+nsb/VJC3r7y3y8oIE3mSBaxFwST9tlY" ..
    "hBawFuZVRFaH/9d62/m9Hv0fZDixMT04jAGa1uHEsG/FmQUy69Bcgm6zqlmnHdLgh10mXq/UnGGnmzDVoefs6BHqd057F/cGSihRgTeJyCEMtnZfLeQf495i" ..
    "UlK96e7qz2AfLnukDS23DPOk9sC4CfB6JecIgmHgChR2Bf9zwVsG/9lJVjR00xj2OjGcU+rNae6gjfEQrORtXNzOcyQAVXWcynz7HCu5CamdKENdf9IwDV68" ..
    "M+L4Mg8+Tiy0qzs0Z6ucH1KGaPr2Ypi/D+n5S+AvBxW5vp+Hb7wM/NyEU81s007wWYIojF2nne6xBkMjc5nR2k0WncPebAB2hyOMduSDE8cPwpdASdHvFf16" ..
    "owDW1YeK4PM1rMTRkVlBL8VQd3W2V9na9BoTqaX8IngKvsjx+jfwitcmcgcHsoMRa/96Gun0Iu7ps7wMdAi1RC2yJlcgof33sNxugePU1TiyyT5RMolgW3+N" ..
    "oCwbaRgU2BkUHqA8n/fy4BYQvQvepCgdkdF5oz47ClA3c804QTjHeluDBCSM78ENGjkF2mRROCsFWtjC+ff2e9gZcewZYgSJbN6pXPJUVNkrT+ZY/15Foq1k" ..
    "KIRSUbvTwBdwkCKEWT9lU/+WFvUJ3n4WEht5YmAnMbI4/dV/dMSXGROH+Pqo7oQoZjgPaDRSpvGiBZyoWdckzS98+KUt5uJwF2pBY9748jGAInI1UPVjQ30P" ..
    "uC61gXQTPj9shZWh6lBOtp1rMyzL9TTlc1iGmsLIW8nw3BpV6R6eLx629xSLynUbpp2N07tDg2LvVBK1soQEUauajK/q0ckwwmm6IFtMFWFY/S0/KGRUd3D3" ..
    "Z5pkSb4Lr1szT4eVu0cOnyUOMoGIw2wd9YT9d2hgoyDd/wnrOhnJezZuc0nrmp+OTh4CYmCO7ELDR1LzIv51w5vxk2cC1gImWyDPwYAT788S+jf1yc9Jn+Wd" ..
    "CJ0anWXgLul10FcwKc6YqEb/UEbzF54NztXFko91E/Mx5gSEpStMZ4WwKXu+dgByfkLgAFlQLCPc6UwFHkKXIcifwFY+ktDX6jEA974JWm7bn5auLthAUu6b" ..
    "sNljg7ttQ2DlnbltsaMojFuFBgS6xTzWZlsnnUB0ngofYAGTbqov5DO0dN7FWHuw5FdxJm4A3AkXPNzWGXdpmflsQvNGf6KvJdMkvdPKJtcvCm/xa8MtqKyl" ..
    "H86bxl4D/5BjtbiZOkFsIpDko3k8SKzGX1VAQlq68zed1+b/cY+glIpAlb6WyL85+qpcCK2T6yubDec62IyTU35XoT2mNyHY34FbYBPRJnMbWqhgunako1HE" ..
    "1UieWkgOSXzrkoN4TAYqzwoQbmBNg2ewEtr4RNmN0OyF7psPS9QmPQi5ge3tZrLKUDUlb0c19Za39aB674OyCv2oUiUzGKAzl4sXqeJGZUeBk1jXROVgm4QB" ..
    "BOqiA63SlfTXi40bGG70hUi4t3TmWI3ONm+ZDIGhB0c4PhGQq6K+Y8PPcSHsAOGdqdiar8ohiOP7hVzbMvbvdtkXxdAIz6vJ+yGaM2J0y2mkPZTWdJTqyt3b" ..
    "mkjjVqROL3KCyM9+D41s2FR2UogiXHwe9o+Hm8gqyWPT6SWcDidYmbdLHFT8ymCID0fHrOnw2N+KwVX6k62/22OES4xY8M9uUR0vPddD8ApNIc6WV4MWkIOw" ..
    "9o8BKQjiDJyhE8VXY77HOhLgbuy7lA/9jKIbybTZ6gO5gaHQqgExEl17A+nvn3hKGTeVJctmHtpXJsc0l6Ka+gbpaM/reP4KjPENMLzgvMi+noxDSsDLs65N" ..
    "0NHm21idMWpUC/8CBFoHPZqRyEBeoZSzRVNpw5pdlJv7qkU0MKM+Nq3cWm/s2u8LntlyJa+Q8HWrd2zbqV/KJatpdNge6kekny7B8AWwvcDFBVqO86cBJnjk" ..
    "VTvvtJ3hFj6FploUAGVGLqAaSqNJL2btvwZQYUb0sdcBSpf6iEaDmJcCuQ6l11hzOVdR7DK9SMJvhUYn3vEPoCSN0/PUJlpI9Ad/uLsw1h5dKXkjpk2mVtT6" ..
    "JNDFt5tcNn3YCmOg6MmwDmjk8TEAu7XD3HEUjX7RR//yB9071FKwi7mrv4LhsG9HX2emvMICGRdByWJL7jPufTSvLhxWDyUwC8+rC4NxQpiY73ujaY4BAMqI" ..
    "wDHsAiCRJqRHiUcD5W1j8A4sMy1QgR+PmYvJqeup0xewi61WNBydNDp3sFUC8EO/8v2Q3xV+R4I9J1sIhEyEPl53wPUcPoco4s1bVNKR7aUtLVDB0OAYuk8o" ..
    "R+vJzwfSpNjApCH4X+jAL7+5cqeOkOL9WZZ0D6ZSbjvd4au0HjxCEg36I5YPQGmC81BR2KanAYjfJJ3ZAbf4o46FLFvYauzteKjG1xIxITfEDSZQaptVUMSA" ..
    "HcFmSP4St44wwGoHBbcSGwW6eRyn9KVoxeqy1QhAI2Fd8I9GmxpMQRBM+U15znBlx4jEdkfcmTH8IML40ypm+HopP1Ib8uTkM/2WKTc9yLkCIrF5XuJBFxzz" ..
    "ADBE5Pmr62xq5DznCN2vueSRZmC95fTkInDcjSFZicRw9mgLKPpyfat0RgRQOGE5F3eixl/56e0rEuEYazIgcuhpgp+FD3Wv6PUYH4IBDEleY9V+86Z1OBs4" ..
    "IMzIJ/QWigvHAfvS7/mtmDChbjXTuwyR4zdINfiFH1MyRWvUjvAIJUfjyrglemqWeQx5QB4lVnMaeRmUErImoHVGTXluKmv/s65CZ+2i/TY0EcgTwpCqEXgN" ..
    "z1jZqQCU2Bm0DniM+6Wf2U6QMj4iiYtRrEW8Mop82Vs0ROqNTQxVzlqWOax5WLhRVo5180ET425KVw46bt9DJROdaZE5A2Df/bwsA+cgn0ufP/qzXeQYhx7v" ..
    "L9fkbDN1b3RnCliGTgYhW+WhAYrI40GihufKDGqaLjhsQ5Ty/kXEXlDbemtNu5c8gT1hKCvgF7D+jGj79isboQOBizfIC7/cWdYpYbA7ry5W0xx0va5z1kXV" ..
    "4ufwQNg5/G4uCBVFqkqfkWrgdusqrqhFPmbbylfxWVMZ5U7s4VFV8hpzPqzGyhR9BVJGMwEB43eEjGQ6yvJ1+IcG/lXwKH/vHHVpFFO5LBjSLNd8gLFZk55y" ..
    "d5H809cFioalCW88GGFl20iq8Qn0xU6DGgJDY4TKoGs34TjMBiK14424/vQz34CTm3couKDN4qEWkm+266ZnVmvBYQbH1qrg2zfAf3g5HYBIEWeSBgCudBgb" ..
    "KYn64QywwVoPl5lDd4bDqWT0qhYqwgXJRzLZsj8uF/dOBybxGkifkw6744jAmcw1v90kOfWwQT99Oep7jWykaYBW7duIVfVBELmw7evNigr09cAwnek3o+Ez" ..
    "1DwawH+FC9VeVFGg3z/9GfvqbpxFIirDFOy2VfUZrmjmzuS2cp4GLjf6LCEFaQfzVFs/5oclmgcKnL0Gg/H2rkn4X31WVxrcK7hHpq7Mz74Ugph86HCKDBup" ..
    "PknakTp3rTaOGXWhc2Dt8xPDaizLuGd+GE3zrX1PXeREkjoKHEY8Y+RFgGKf62qANCtXmnI7Vb5BJApoVWJj0bmjOC97QfDKThLydvw+rie2LH+rGc0mPCL0" ..
    "Gfybtn5tpWGUiX6FKs6Is53OvnabufIwFW4jNpipEsRM5ZnAF5eci0Skk3h/8kR0P9HczXLODZc5s87Yu8gQYSvzCHq1OZ9xSYBqnJbDnRV/sWR6EAQL4szU" ..
    "FTLPgbT8jf43sdf7xFCOwrpVqkr99N4WlQimzcpTKXh/YcMJ1D4zSSn0rc4zkqMnry0TGrs7qPYFf3Jp4+m8SBTl8sLjcuxUegbVYcGDrFGkmPvn4VhpAtnV" ..
    "jDsMQcQKLBNKW3oD/vzcFieZadbGwVD9ZtpEO3tdO+A3BiwFRUZwhHQparr7uIxdIJqQhhvFzkb5WxBVTrIsdm3W20ELS7wXR2dPE7yXrJx/h7rourLG0P1Z" ..
    "3ydBF0Ej+2gOA4vdjOZlaIARZLxzObA0wYUMTGpb1vNQ7nBN4rmVqCdugzyJmVscb7yXRanFBlecBB6lRCbjcwynQXlCZDYeAFiAuxUVNtoA5PyARuqVbWwG" ..
    "paQgEnYt0MTdGLpAqrFltcX4/fDUUzmreo5g7kfqaUYHCqyBgJByMDfoSIyPHiuFDxyzn2LHGsR2Bp+f+WeX3CADw4tSy45zrHEKXieVoI6+wX8LoUg7RgKn" ..
    "QK0c3IGLWoA2lwFPG8DDmn5VbbK14StiLAMEfQXCqU5C+LPsrRp2vjpwsCqeSAWVm8gngjUjrnK37hFtDtgbOusa4eehYILmZnpWy9h6kYQEqX14n0a8bzFk" ..
    "HzBdX6bFjOme9QMd0FIvm1gAIe1mJdICgJ8RP/StKXPqE32mw/uQq7AtehDezP0WnYKpMjmJekpZZJmDx+0xRE62yNEDYrq3qKxE8L5iH7ddNCtDPONiZE9u" ..
    "Gl30K80OHedslitwxG5rz22ME0rZ/Dfi/6usnNung6Rk1UY2QSgd5e7NSFfoZSZVQmpglKNqw03pIUVTyP4VkNXV+hh9ZjDF+oVZdSyWw2B8S6I02O8Cm/Vo" ..
    "NYx+Je6oYJN2cndKqD4a1YQ1nsygo7cUJ64C8wfp6OjkLqxvKLJSQXA8bh05PhbyTfBxl2Zk8+cmYhPGjpzGdgTZHiJGXZMSGEOkoMN0Bda/QDICf9GOxZAb" ..
    "/THFty52jJuBgIVy0tgrNrBYAfW+x3jPqdW7kzB5z9b8NOuEv34401LYoeMJB9if+w+Oxp39ZeydC5OxKgU9DcFUd0h9TWmAdp1NvJ4K/PtyNSJJmBHxACrL" ..
    "sBV+hCpVmw7oP09NVHJO/wmRJ6s/LCZ6gWXuX7WxPcKcc01cVTxZWap3KCB4KzBrmTmaJHw1mgEtiw3OEg1nsbEg4TJ8QbegCpOSzAD4pwH0+6gxzTGX6vkx" ..
    "Gd+3Kg56/ZRfPZjxg6ArXfSImjFi7YUDoBjB66Ven2EVAMnQFBWXdZVWX7bSN7yNFanbT5LLAwrHM+CqZPbsXustxuw7L3pLtH8l3N9P6lMenLPea2H7+rpL" ..
    "KcmM0QqGXYpNrFSMOBygwFTWs/t+VrWDo6WABOaJL3x2KzQgrJEVA46eeZdTxlQzLg/z5PlJDnZTw+Lr+wphWWPvLgmDTn91kN52S8SRBdYaH+eORWshVpAM" ..
    "p4i7F1QygvyTwsX/31JRgSjEJFlg7V1e9dWhmyUYHN6hFMVdmCXDwVhbxfAPJonYkdhBwJFVmlyr5SZ22aw15wJLcX8bx8OObiBQ29KQORGYiYAkAWNsKrRT" ..
    "UAPPdUUwkU98oia3W9zNRAhBAyZ+UFFnDqx/TQ07iLKFvf6KM/He5CpjSKdfNS/jhEhxeUFKo8S2dFuEPwRTHO1glv0OPUJHxXTPBjJGIwRD+LOxYeVplOvW" ..
    "l6S2NQNID3NiZX7iWkCp4Na+eKuw5tiF8oz+99SyyLftITN5leRUCxR/9OrGLAUMS7TNTLLnjmBCkI+0liS/T1lc2E515qs+TZcMzEeZmBzFwv20jiQMGSYQ" ..
    "JREDpvPQbCeuwangaJTUxEmXdlhrrlx8NHjmD8+/zhk0NMHkW2iPd3+fRv/lY+W4e0fkKisG6BgY3t3V87hf8Q/aN6yl5RUhmoQOertEP4rbFDDrkxJDrmU4" ..
    "iXcMZ+UbtxKtMeDDCxPHr0Ci5/4nF1KyRp5WXpKHpbP4DEkSicFJwW5W5RUf8wRV3rff0UulXy71I3XbnDVADKx92aMfgk296XpP9LBbAAguTPA0g4YTJqFf" ..
    "6AkQmtpRnONpW82NOj6Y4yWDcqmvSfCSA9TNpIcHqiRKZaA/iScyth/nBjklv5bGZghJi1jr6B81rI24dHg53GMHFv4OQuOvca5DimGjhT2brhTyXc0vZROk" ..
    "OOwbU98uw+VxubJAtfY2WjaJL/JZ9o9UkP8oLG2vnVLGpNZKesiqDQAM+gDWXMq/2FBA9X9P7PHknoqiurBDCC3LKk0TQ+5gmI7Tp+xYLqPTVTvCSn2nDfwi" ..
    "hPPjYGXXf5t2uG0zFUnI+kBSVSUHdpXhGjSK0I6UVOezeLi9AMoIWZvJWa9JoCErorWKF+hQzN7On2OZ4xkL7j0TL/7MH51HXNW49RMHCbGFlZg35JORfeum" ..
    "YUbdlzfElCunijdNofOv3SFM0ULUKWhjf7AYQS/QrPHPPN+gtAHy4SeDKwE58HKt+wt6hVHCJ9PQ5xSS1nsfRJVeT0ObwSKA5GrVcUGFpDYiZIQms04E35WR" ..
    "msW/P8oVU3hM1IV/MmcOy1U6kbsbyN1prKcGqD1P6qwKdcNGptDvRxnjjPauNoVudv8dGpmec5aBKBxEbTSkUD2CRcuA6qxFrjVdhqgItT5wFNzStbkok+5W" ..
    "fkghWQ9WkNADLt4N4hxz5IzBRpriFPSVveY1Yl8381DtQ9v7Ai8BUWuZbmmgZ65BLKbSL9WkWnXTyuj9/C0DCaInaKZ1jg2rXbuA7gnaKTZXbcuS1hLZaW58" ..
    "QRMrmAY/kBr69RbtKsJiJYecrLIRkNCNOf6Yr5l9iJ18cILHte/j4yvdDgpIdtOsbPLk9EYicvW99IBlT6JQiokfd73//wDEznrtuqIcpfOW5cwfbtoNvReT" ..
    "IE2vasTrVTyUi1et6F5N+aCCBXEvWubFacnSLDXBHB7M1ojyZ5izbv9RgIeAbxKslipXY2OxM5IEzDJ95jEOeV1hWcj5vRXKo9+gQGWSxDhNNNtzXP+RoIMP" ..
    "F1iR5dLUIOBStoJSBgGhJxf4q7ftmt4w/Os94C6poMXnRWwdcRF9uitBPx+yXMnr4JYtwSZEYgC9Tx6Z5PV+0+bUCYamy+fN3cObVPNuwUx25tM2mrDEqZOt" ..
    "5jv4Dcm9/Lb1qbKtKnXTbdQDiN6ehV26RVAB4B0LIIUQ4JGGhQh251LJkCIhmJB1I+GtJ14asox8yri6EILBdKAkZBiVPJ/LA0VoFdNkPJr7uQMT4UdLs27x" ..
    "5kBXKr+fHOiOQUAw5xO8c4ifkFW+Dw3+ErGqR/NbVMEQpAIholdTHRumiOT/G1gaCbwDHRGivGcRvWXmp6C6yJ+qBSbovy3DK0hLpYIawyAGOzeTdMTpzsZ1" ..
    "7i3mqmsk9e16dq/s1E2F/+ky0eZe3nsqSJXqPuRwI9d51ehyV0TAgOSF4cIXWAXs1pAxRKtimV8DRiF6aGA5ZDKp9vVg/z5E1CpOLat8vW0FkW75rI1FHWb3" ..
    "SghaNvl7GeN9B7Ku4hlHOHyXMrYpTs4iuoiVtjwFE6RWYR0igijDCU3NI2ddEEIDOHkLjG+2S6qJSayTZnVBqY/6r+XjLbNFP4Q6ERo2UhnYKxBCUhu1Z5rW" ..
    "tVyDPxRkaTNuXwP1XexIFUODTDbhYwiceJkgYpGLcM18xXEEoO8dJHKO5XRso/0aytqCXPcguMwo7q0l3Qxbmem0cn64O3gECvNutzjMjyBZS0gMw4fSBzUS" ..
    "ydLzNYayV9SHMgmXs+Hk1l+/tg+QnV8hFVpMI02gl1alDMO5WT19aF1TI5g0hKnynRW0tLzv92IzDVnB7zcmNSe23CPpwkgKeCFdcmldEMwifA+X2TyH3jVY" ..
    "H3bM1uqBkFTaxNvjAM7ZySUjMk8KF9gdKmCNfIdl0hecPAxfPLlVCfgXpD12p2wAv4ODhAZI9OWoNGlQWRKXxOihgwxTmDca8IgWTu592sff4nCQVrYdzS8+" ..
    "/uhvyyUJ9IaqL4fqXJYQS5nYV4DW+lRHh5XxqBJZBYQRGIAdpFLYP3D+YR3toL9Lae6SBc455z/DK3tQ3xFuzlwSEvEVkMq5igbsk/pzBn4j5bRCPPBWbXMr" ..
    "r2vKW2lMjAfiGYRobig1TRIdNP80iIVDFLxm5c64psmI0jx81C91lcC+cV9EFwbvT6rfXKvq+Rx6Nnu1SU2I6VC4bqflxDBCsxUMN39oPbJmWvrUz1+X5J7a" ..
    "yLgB7cUh3siiPymnb0iMl9wbGd7oRFUKCJfMPJaFAB0YEG4Fph3lGa5n1CU3c3OBoRMEeWcPsUe4oh4/BI15FKS6fCMCrV0xYgCq6Fde673pko9P3uY/IeFn" ..
    "D77X6P58XDE+YcdeSjrKtw+2iDtumvWniVakOa3ghmU7YvJ+tGqTPNmrY55Lyoey+5fy7QV7DuGq08v7OpGTGo5d2JF/sbqWeXyb9rinh/J/81hxCJBEUsDT" ..
    "fcOTAO40wNMjS+/EilkHLL8ntlvium1nNbjMhMeEo6hx05eGozlKkpDjJMJ0WYZktm/H8FqRqGPuc+cDej0XjcR54w4kgkQ9M4zfM7LfdG6vgsc3InHxZxOv" ..
    "9JUNAWdfcbK7Jv67Lx5yUIZaC/8JSmmZKpavAeMAf/IEYlDRUPzcNP1xVEuiLdEjJEgVCc1+W8VLVIJcxRXq6E17YXAsqrRFPg8LBFYsoZd/XJGfZsnkYwAb" ..
    "8rQYJbMPtOsDYdROagsS+MxudmD9Ex8IG8R8f8dXOH6Fg39Vs0VnRNzNGEUloCDU53PrnNqD0+fldVvllUkPoNzUGhOUy3zgGDhh/3+hofiGww+mlir3bIIx" ..
    "jyq4xfMyA6Q1+qqa/ApH1Pd8GAT5zUFzRi0kkSubZoex4QovUTmSYMJd5/tmXOwlkrm1Uw7SEBR3xzhgE7FsdYXDoz3EWDOmOmpW9x5xgI2wiaUbGJGRPS+1" ..
    "yQUzAOTngTWBCco+DGMHcyRghgEffv/ngqu36/+nByb82acJBQ9QEHN9fQoXhFeJXPfxs6SkWnTHILZ7iqILEHR+RoVaqPcewkubYvG/pBXsAUkcUnr0ibyw" ..
    "Efax3/vHIIgRXwH+MPwLVCv3QttkB5JCSgOyO2wFTpmYqufspeuia9LjMnjjvERLqn+co12HGVFKKz01cADddegWMCSkgns38oX+N+AJAhhwDxid8GccFT7B" ..
    "ybP+sIAGQEp+YKtMTxj2cn90wH5c7Qhez6Xo5gCGT+iZK8peya9EfbiW0YSfcZ8QYmNFrlXPeDXY7fs72xRXkN1llhPmh6dxTFq0u1AyWMXApnvAXL3g1c1M" ..
    "7t6MC0BWm6hIYorocDimk2zNHop9iw4IzMSJ234YffH08jkCyCJxlGyisRW1ae4M1l7oKhEJiVxP4f5H5d3NeH7tO9uaOy7zjnYA5EMrPDkyfV+oT2VvvrkY" ..
    "oWEGyogZsC+dJLvdNZRDfxeGaCm3LfjBoLDjajbpIjyKamCh2xpH34703Y5XjqMmTQ72UBfrufIioHrQdBJ1y9T5VXB/rELGuowIL597+D9IhuKUOn69ZPAP" ..
    "pEK8K+mcYcTn7AUAm88/R51v8rTRTQ087VGjYs6IrbiH0ZSMGMvZ1Tx2tYXt2q37ARiI7iwG1VFvXDci4WCOwnQUZFc6TOWx8KCSkw7Xk6XM2bfnN88UDXw1" ..
    "OQITF1unZk7W7OaaU3CFOy5qEPNmr1RcXFpzog0ADIxOinmNgnz8TlawxE41JMRohhInAS6PMuNyQ9OhadpcwUV5aA4i2fHlJFLjtl7Sxg+GurkkMz4AwuC8" ..
    "6j2mcfX0HQNjvQ/7zOV9YCNrHt46oSEpb6R4c/xRWggPU36jm9DF/27N8vZnsc4ypg5bMGNMIiEGQNTnC+thqZfrEGp815bhGiW/uWS/i4ozttWSgvLVkgIL" ..
    "nM2CoftK4m0BAPqTGaFz2q+lrOTaWxjf3+aLar4s0JMgrcdxI6UM4ZHFlVmkEawd+sW8xnMC5Enh0n1X6Fy8efiayuE5REAkOAIqeSMflD0vF4tFC5hDBwPC" ..
    "egsj+npBs41B2V3/nZH78uAYtyx3wvVWiAvB59s9q+CN+z7H4S6YnrFXwBHdj83JyjZ5fO+qh9yoTA4dqQJpAwsPOmRL9WGB72FISWemmYkd1Wjuh08p5kqh" ..
    "Z7AnKHaL8272YRznpYr+BwTl4t9HdK6+YI27Cy4ksLoh8BwBBlHqx/yEw9ASeAQ0oYYxUVy5HtnT6o9N//TUwiHkAYGzPgRNmPu5bSQbPds7wY65D5SvxWnI" ..
    "pabf60MCn8bQlwA+MSAHukWyCMjmB9WcmUJKW1j24fp3WZjoDI8JTdwxiwx5lqdwaWggRDxZrXsJ56b7LLJHO6YI5S8IF+v49uwXAEN5UR41BZVHcFhWUwsR" ..
    "Zl+yX04QrYIXc6wlHAQbDRRSpHW9NWvRHWgMGWhb+HtRAMz+U5ALSv2HCZzCQb9kJmBVFyqIKWwM+2C2AkdqnDmQCbwFgaSyNCXxHKf+KKgDZHVuoiwobfYg" ..
    "qm6kXzQWQO9Y91g1ldDQijqNaVpK5slItXAdEX8vE2FVdj8CTOvZYGn6nof88hbu/7OOURmzR+xC3Oxyd0dhSCT2WCpqcuqsi9+f1W6idyr2QPWTKZSKVVnM" ..
    "D8Axq7iwRS4hqh+mpVmOV6B0K9K2njD3ZOlAlZaxM/qKmgyhpEy8eqpc4wQUfRQHA2JU/K90JUz7gWX87+SHEz18rqtbU0nl8ODCbfq93S2guGkoPls42WV9" ..
    "WWvmBbrrMzcGODeq0bSjcmYFrTYiY4T/j15zhKKB32p4wLklXgfKOWtz2us2xkTPY2SI2j0Ce5KqP5x7gP9Nu5f20582NqwZZRYfmFy+GLbUyeiWoF8Wgrn5" ..
    "l3RtgERtnUmA9Ceq/CmlalZh0GOEIBY61VKFC7PpAA0nOc9ZPoH32DgVNxzEsxdd3MToi6ik2Jc/dpMwoPMbgpUYtniAiOmPE+f/qoRm5EdLn9Icv8pKOLuc" ..
    "N8j1M31i6H3amYLXfW+wAGmJ01mN9e0dUy3I6si1gSXodf1nkgy9p65kxfFrx8Ui2O0sELz6Qx5Sh87s4bQWJ6hUgo7QLF3SMXMqGY/fP48HYTZ44D63TRTk" ..
    "Zyqwl1vzZTdq1ksj6MehY6SKE2IIWVjn8oARnRA/GcE6dDyhFly5zrWPmcSkcEQ0OXjgy8m46DgMMo2NCFVHrIRCwXUtWSkJWZiUb5fkjVaOR6j88XNc6gw2" ..
    "+nsdnJHJFBV22PBXPWoGztFlpVgrvQOigpgjLq/KwZqEatkc8ujNUsdA9wQzsjkGSwus6ZqYpzToov+Fyo90Uvfjx0499rDfdwy9oR9MQ5Do11HNbhuBxFDF" ..
    "0Az+pmH8z3o8XmoCbMvVCtEJJ/4YAP1RSi43511qTM7ZyWqTzM8g2nXpv5Bq1WswOEPrQ3gLRAR747GdO1PbJlU6v/3qf8seDweR9DHK74PivY8e9Y24vxgn" ..
    "KunfNcwcGSOPIuBo9pl2ZDwXsMeoOdaFwG6u6Kz6Gq0JnMRTxz2f9J8KqSn5ZPUxUxdjfVdxREJXMqoVpoNlEcXA5UYlRwWvZo27dfrAgM3BZKJzpg7HVtIi" ..
    "vxnNJRnZ12y+JEaT26TGQz5700LeBdtzzkV9EQRKB0UxccaDU1MnQQEgsVy+NVRGNAGjaRyEZ0LA531HMSmjezL9S4WF+DKAG+IhLuqEhGVgYhE5bZwq8vTI" ..
    "P7vOsx/YUjrm5FrBNPfZpOYsTzT+4BU2IdAyQ7RJ+0M03IiNFEGviFBN/8C6qyDnNZGIzntJryznmmvF0GoZRla/gGtnjadr6YwLrfGU/kh9ypWi6UwVDisi" ..
    "JVhz2sjyLscG4bU7naJLRVvtCBb/vgZcBJCqB8Naiu+XFrFM8C8rC/PpacJmycIwugNG+OzuSTy6xdRDKJocfZEAcebx9I87VDlr7vYCUVm0h9VwvtXHxxyd" ..
    "63BUd93nUGyKljF3byEkZ7e5ZVPYaDAH0IOU7QJSTDbLO8R35iI7ljJGurXoINC9upRWxFv9KE0a7YNoeZBvuAFig//+4gwDGQ3SSfQ1uu+Duux8/LktDkQ9" ..
    "Fyx7FXI42l+BA9U78H2rza6JGo42G7nuOmrsREy68bY8AhO4aCVUjqNFZwQMwHujnQr5AF++TKwZgTIZhRo6A61Zt5motcyuxc/Ea6hbsGfxyMVVoQZx2auc" ..
    "xc7ci2+SbODpBMmT3BZ6qRZKSbBaQQMcoHMacfE8zGRuj79euyeC1CJHzcQyZXV05/FCMBJT9PfvZcnALAjEOlKr8ntjvdkdIGGHPqIg5aOX9W81nQf/4wOT" ..
    "gTp/rvDxlzRkONXV1jSQTLMy2V8CBWCUPMuS+mAFmQ1GOll/Ug22lK2dnQdHrNUHRtNkQq7jSi4UFJCqTm5lI+ac00Cr2SS8SvVI0azNn92zsl2MR+SL2d0q" ..
    "NavFfNHhXSh+1KCLky4QzwZng3c5YUxLzh+exsMlgkD671Kowmwp5jfLzbZrxiYKP3FF170ctusbvkbgmkrPzhRq/qW2iq2YRjMJuTB+2ZS5E3Fuo3FFj5fR" ..
    "5CSrxccVo0ei6h6osABWi2hshT9z9gbF5X2Mc/qK14ey45I3lhNLHPZzf4SUQk/24NwVQ5W3qRMTVMZA11Z4ffxxvZ+Pv/H3tdXY22/KLTMksvS/MtfXt/I2" ..
    "MVs1eGQFlhNrout/Pscrg6RR/oMVdbRAAncv37edpEJsEK4KnEYdriChe7ATdNDXEWWhsOCfJaNGQdk+SP9pBsqF5OHsjIZc//6PEp02OYlbaQy5l+Ju1++6" ..
    "eyLLd/Sbw+Mb9TZUr77zc9xE7gkn4tEx/6cL/eu7KPT8qTTxfDR8z3XENaP30/fTOdsuOMcIhSLyqTs10fG6/liRHNa7hJP5Vu3XirIxR6vbVDrnzZ0ICxaZ" ..
    "P4KOz8ntTc9oE5TknL6DoKNXZGPtNwGnTuwoVLN/Yo7/BDHNxP3M+aAi26EehSu+HsVZffsvliMTkdb3VkhJ01zbNNjgPTYaaFgkkizs3151zrSeIqK7OlbC" ..
    "vGaoo4e5i0W0hHlGvwgBXbfhbDKcNBBxSM73ARBn8ZZ55bSG+hDHfQAaXM0iD3AcyfSf/tpALvz8Jup4Ez6HCZWJXWlFoTR9Eqn4Kb0wF3zO0bN3BUH3EUnJ" ..
    "XiHw8f43V47b0GHXL3Lxlt7Hfj+VDwkjwKChjl1bqNcROFGNVenxhWobabB4KC+A/Y8JPqoGd3XEo2XSLHBeJP6J7WluFP6gGEZEoT28xf/lc1jIqdtYgFoY" ..
    "MUESnqn/XNswqbSxLx0ogfnDUFHbfPmSI8UdepDEaVtcqiuIbxqS39GmeI13gGOk6fVltwn2bTTzjdQbZveMTO/FYxf7qHr0CSGMFssShwF4akyKl8jNOE28" ..
    "WCJKTFjx+gKEjTLsvsidxcoP+J/riesWznPk31wShVA/F17ZIgND7X7bO0QxxdhEYLo6v53VBaPQSWTJVuxgF/0l6eJwaxDVie5o9UtZ1jGy5j05RmvB1TxS" ..
    "ueZbBgHzW5TK47XKurMbxA11NHVOCXobK07YADOvbJ4/0d75aaV3ICKIjF0Nl9HMeQOCukONB0DKxeFuIH7TuioxiOJC9qx0q2ePT3X1sUybiFZMy2ybkRCC" ..
    "qllYvDh5FsSleA9KhqFUogwGgO+ixvkXTzLIX28pQsOkpKOuMDx71gkA1UcrKm2sDISAUImR8gRhHmoAW/CbD00Sftg+F4B6t/ISayeMwVUBc7aicaPjjM/w" ..
    "bosPXcgPJD1GO7hSYokl013f4UfYuOL5TOHrwBryNSRaO9X6G4Uti1OPUG1iYZHD9qBlULuNRvZszNV7P4ZlPsUXlp1d8ew3e8S38z4QoT2hczDhwX34KYbN" ..
    "b1w7oNLzxv2P63FDXFivUU4BPhWQNcgkpRq7odFazJWwiiRf7cLrzSjz9GKDEzA81GnCpOX3WnSP5zvDmhsAG1nsJW4mqLMPN5NQd2rJQX8oKSBggqmyEw61" ..
    "E0EgLwOigSpjrl12qEodfW2xltaCwP6OVndvq04J5IJdVzlORbSH+BN2eogM/69vpsJzFTMb2TTtwXebCwCx/5LaYTmmJkOmLOy7P3U+X2n/oS5o5nM2sJ2w" ..
    "sPXRsIZra1cY2DXy9SSJ28WTnayYjv9NPwN5LhAPB8uuZRbwxIar3aelg1tMUi6OKHh5y619kc+NjHjkYQhHsBqd6FmNY4x9Q7O0aTSVVKla8slqwWjaxe4k" ..
    "dBHsIVf9cUyEdWWkb+DrYuoz+DbDcR3HvaIv4NXy3pYVI2VdQ+x5w8c5BorEURhl610NSJiEwl1zzhNirkc4lLtvbrsIPAh522X/d3v0bQ+B2OqL2rAkNWbL" ..
    "LRJLQlt+NTxt3F95Zge8qXkLiW5FOdGXzZZoQ+v3G1j4DWg1NcLIahqNguaIff71WizBkWRcOYKgNF5WID9aEL4muJbianKdBg5xo005tLqEwk2tDOgNkhOu" ..
    "sw6slDDaSA3KrSYd2nQmokHPfE43iiGYXGCoroTZliY/ipFuT3WtzFWwIpKKcmVgS7d8oylwJhzUB2TFy07v/wTzMBVMwiCHVfvNiJc4dFxlvGNOXf3COazr" ..
    "FJKjGk+K5/L73WLp1NHHCoRQBeYu4jEqmXkO598kPE+YJyZtqppnCR2ixvyG09cWto2VdbWUCPj41xfQ5T+2UbGb789U+OFXA+T7wNm1XWhpbatmo79MSq6d" ..
    "M0xpCdrrCti3Wb6Gh5aa/yVrnho9nPXjwSxNMveIOa8GWI5GHmPug7/oOgERgPwofOpUSnSc0taWOY4tcU6LSW50v0lt8kp79rcT2+WdVAMKjwqqHYOxXIH5" ..
    "jJgnDmjZ+K1LdnOfOGiBom5m/3DUyAheDMsdUYyxJgv/gyJWZMW9XEa9Hd8eb+HRZyh83F7oVBijuC9tmietBaUoRgcfnvMHzEBvJSJKck60l/t9B2gEu9ja" ..
    "8VySuda3GPdXBo1CaFZCFAjq1B+YYhCt90GOMjI+l1ZcNMi/sKooiM2zOTFSgXKhZUs18z8YxPuOdMfC2BlAiF7OHPO2WbptR36cv2aPSPNOlBafk0eYczl5" ..
    "ctNCd9kN4ce0Sqpks2emGNSjHQJUouWZ8bGcqqkYxWgPjoFXOQ4W2eel373YaKGMe8Uc+rBh4RXlJOU4v4lVPUqiHi5XRTAWodHlCboCNBe9HIuMAK5z4+px" ..
    "oIGonDuBobNDqFtQyisAkK4BpVL47GBUn5h2/6qcY+HfY592LgTeYzfR6Z7Cl5XVkwncS6YdUvnDkjnQpFztf7W/PO0WHxJ4NCJhXdvBracaKd4J4S8nCGQk" ..
    "gT6/Q5vXWi1kunb0izCGI0+6ht6fy3h8gmv+FTVGBKUhypJr1sluTL3K3VpC7oOytIQ3485+c9akRfd1WzVQ9nYxT0ggjgRQlIwPONNhXKz7X9pKEpq8zj9p" ..
    "WUsAK1ma4Nt1eQhen5oXbrnRsKrU1kaHbw/+pVk8ppTQ9yamx/oqn4JAHQXdhhm2jgZqHvXNXCOeLu2SCpc9B6NC2qWzJq4ciVinKSFtWpFecibqzBffuVh3" ..
    "c7yrzhiio8qnOq2M7u7WvOyr9h4XqJ1ChBX09/zFJDa5kYfF2o/ZAhl8SjnnXNtQr5nvxdHPxFIIrLLO6KHPpWK9MxNBxBOfLhLCBpuUOH+XFQ29hVNtKvpZ" ..
    "qqR6cVzuDaQp+CHHZBJLhl/b96eXbos9iEQJsx2mHTMDN/64jW7vN1gGREmyoL5K5sVlMSz2Z1wvWuYAzBl7Z6t49d8bzloLf4J1FTozsFWUwxbltQLSP8nB" ..
    "x3aCsju9i+v0p1pnHox0MyvQ61AGhbdokvWAu0jiXnY1l6JEfhM9nC8g8WDsllFkmZJRTwxM9yxalGVwKU5471E8JKUDZDqeyujmXu3JcfxG0esgjL1KJtxE" ..
    "967aR5n8iF7zDaOEJlovyZYSnAsHdJQJZH88Ku3E8xnho/PX/VBNdXQSCCYUpbtGE0KFBKh7Yy0bCs8pq+Cpnx1itR0qfIckPjE+/bk+iVxGzLUy2MiObeg8" ..
    "0XXde1f+4k3RV5754QfrlAWMnTj+jA97vSR29ztPCQX5xCTFTd/bIXQ4ZSuMvKUTQciW32SCZ0JZIydfqb5G0X2ZjS3Yr6uv7L3vYbpZCika0gqTEr9Oynge" ..
    "MAGdRKf5V+oZiVLDanYQeuI0fboMrjZSBPUpq1BMWXDOxm93opaI0XtVPwl1e7jksXb45o40dssVpUij6HyvAq0QeMUXdM5RRZHuDgdYIS3eY93FS1infa1y" ..
    "MZ+kz8ch1ozNkKps2AWIASXqtoYLYto4w+cIvjf0zrtdoVPaxHy4oNZY+Dk+BU2U8v6AsSiFbaG31XnQfoB2yjJbXVlucTH5lIV5zFwiZprzTcyU25BjlaCY" ..
    "gJX1SobBi4UBspp8N1mbmJbDVTd0GWKbpziBv89gv4pQgi6X1eZrgvuSbNBhNRzZ6Nmw1TFjwIZDMQ0t6M4e7KKrqbkKoP/JPdMetFM96nIpvwZ9KFY4L96Q" ..
    "tN1FkqJ9/bvR+6nQbbcBVt+02zCMP/kcAeRjC3Ul4vgCrD/0W3+CBU/SvisUrQeBxRMecnPAgsrOUP4pCWbwddlnlKygBaRzTrRDJlR5KO2bWytBFpVDlOjM" ..
    "BcpuVVaiom7XrKlsB/G6SHq7lIroHDmve49X4KxcGb17NdJalEGAygsGnIrKtQYF0jlMe6nsVGeIWgQMXXV/zXk5l5pPnyKi7Vtch766ejn0FotnVwf+2wio" ..
    "ixPq4hiH0FfO5XzD8L+QRbYcloX3quN4rJrcdVmgT1LyHumfmekKpZl5BIVSYZvoBjmlLIAcd1qH0+bDPhWW8hpm3uunPiZC2+SP2pFi3X74iRAZ1Zr7kvF/" ..
    "lyMctEVH4NFmVH033+Ho2FlE9Z6WhhMNgnz/Cg78zkul1Gi3ryO8qoSKQEMvx9zu7RlvRjGnMsOrPcHut2rTBc9sN511csr3tZhOYNyMllgvCFI3KKg51IF3" ..
    "ZXm+tCvxBxQvFLdny73CdeilNlLW7V1BGotR7IK2CNq9W3K3PHVnFp9jQId8mlDbMnQ1W6tw+qGhLjCHJFWesFEuh2oFThDlX6dqvhqayGk6zC+AXjRRl+j6" ..
    "hiCbFTSJC4ovvLTQg9kQ4Tvt3Sz4Y0gAUbrHKeIv58xbivpJm3N2PddWvJdoUXDA55gxByQWdzGBctOQRoabYX1nhh8VTnSdFwqQ8ISAEdGrK+82vCooNQhy" ..
    "M1gu1XkByfz9bcqoezH1sWl5Fi4MYHXqw6W3E7/A7CgjOPUXM5LysuwOph2z9kp+eLt6+NPfBs4RFbpi1efSHajq4qyAy2Ls3teo5uRiwVIcx02iIMMbkYIE" ..
    "QcPj093nGwCqaKlNJcGTe2ExERd2bQlGqW4cho/vLmSsVxwUGB/5XL66K5C2ABzvX9ftcqb/HgjGC881q9L2+yDZ98Kr5zfaa7gA+qSZqrizckTKSat1NHvX" ..
    "umNpzZHXOulIJzYDEsBEYZ9JawzXjakWe2wdWjTxxJMInN0CB6yQHPluOuSoZNg8OTuejMyIG3T/bmq6Iyhg5wc1iGdxIQr2i059wNXRxv3y432xDzUePf1F" ..
    "pBfgFWmwLFHp+O1v4SZif6ISOphPKYNM42H6LHo+AwoKM2BZLRfIMyWFFgU8d2nkpU+BflYlarVxUyOXKhijf6Oh3y4aQfi/eFtP515aE3vbIJYWW1bYQefB" ..
    "42OiC4PODvwB8oH9l9UlQG7XYAQQsQAnHDxZYyFvPKEIbNIIaTd/oyRf13HPZDEfW8skMiZhOPHfJ13GOWy5SKS/isONz2sNxDIW2+wiovEI/1G0oOPn8kxb" ..
    "qmxUUQ4ZDkmhzeoEKpe+UyArN6z62rrzXMWGebNa3LkKBspz186yKg0bKWyr1LTWVPT9F2TlvxB3p4CTYKfZEkirUcKJV1YBIxCYR8f3YDqT556Lqbgr/9qf" ..
    "O3Zbp7n9MoN6DtEWTsYq2mVw2KiKN0aJ9+WhU0oktCDZasB/oVnvOAECAFJ6kXyQmjUNm6inCT6eLyM4W8TtAsXtOGih/bDV9ZbNrtlGck0NGb0JSvKVmhXL" ..
    "OL8iHm3hS4Wjulc6BsGsmcb4w5gu9mvNhSiISx4A5dLxBH9NeDJX8ZmQhtmqkcngxqfxFb59ebr0tuzGKvDODYwFPLSLXN47COQCdGA6RZHHkAdDllEeXmOe" ..
    "KucP6K2MXPkM6AAQXuUtTJ89F8hlDE0MoBVEqzcUUuLfx6Ar/hSP0d+zOpSpyGGA2I1R0sAhnmyw2SCWspCBsBpWJJlHeMBDpKlNobPHrzerUYWD0fuKB2L2" ..
    "8UlzzbHTIn0/nMzfAvRvw2j3BaBezEqcXi1ql9yoIXU8ARlscWpSKT19mn7WSgw2I40BqxHS8ueXUezDrkLrna2719PE9eerp3B3V98ph1U/dwSWe0fteZju" ..
    "AN4nTgPAweENuPkRbX1NEsORX/QjKFa3Xxbxi1Dvb7w7brc03ZzJA1DDHN18BhzQysvjySliSpXFcy3cP4d2XaCwAVQ8CqsKQiABl8j0ZWSBBdqxUgiLcwj/" ..
    "VGGwQke4VX7uhPL7BxKNYy7IYAiOG+hHcjlBU4oJlcdsx7vGoV6du1SEKIJGil8nubcbvRHYG37qQte915Oozl4J1E19//O4qSyPFfzqfwdj7IsuJwK/xmzI" ..
    "A1ADeuwb1AgjAThW/5tRZqWk3aKOm5PzpYJC0RCg0631gcEAC5WhXqOWhhpIqzWhrJ1UyiHT+SDY0A3ESHBdIoQzbufKPoFjFIWfemqfGcmAAgdVRHuNiy2R" ..
    "ODKW9+hMGkK1jkMOme65eM2BDFfAm44srHc04iX8UJtPU8v34D29VFc3EthLrWInGFseDGslQcvtXs1dioF7f585xyZnQgs6y6dD9bnh3W4rjxKC6lKfUNHC" ..
    "310yt4ZvmLHbWly/YNn2YeVthPGaxMEtXLIJFALjnARAYN5nFd67I+mwfpgQbZ/Ye28wK5wzXKB+ZEYyu4Z3eGx5GpoIl5GDBt3fD5o7OligyCZ8UdGm6A0g" ..
    "n7+UKyrDIi6UyoAm6QO1N42vLBsX45ux28RD/CzMy4bd5b1ZW/g4+HHNovYqfQp5+5EJTcFLOLIsJZj0NWCFYDnxGnjoSEdc3aywJM25VExnpxtes+U9aUBp" ..
    "JYEwKwDGWa5uK+8vU51bbQ/eTbrnld+3YBpFLMSGyn5g73DdA2D9z/Z8r4B07UGeZfZotLr7rUxOPGCPnqNG+iq7wfDJrIjPEeo2n4Z7cYYeqIGkhJ5f9dVa" ..
    "Zt6KtZtyquWKhI61RFa7Rrte54GotgsOZvSlSo/6JcjtGwh9aQgu5jRnDPJr0cGZyexYGFwwJZBIuD//QkrsBnwABnVf6K57o5/MOIjRfHu73GbtJM0dJtTP" ..
    "JT9avenMYuPW2My+TQzw/5+Fi8QJE3vFOWgwJOYNoUc0AXmREt9uk6Zwl6YT4Rr/vsjN+XL5SsyfW5qYEGv+Sl/mAfRg32BTUHJ8/XZ8v4ToDBEp+7A6XwLz" ..
    "Qgq1r5UKo6HAERmYdi6rajH0BfB0UqksuVcmDgpBIK4kQq4A/foF9aujfbmFi9McMs1HDtaUZP2Scf3zxxMtHtdj1CPZJReDiEvHtqAV9IsXP0JDJIuUyzuA" ..
    "MNXpknCdlyNZpwUxJR2kTwJc+pkRN8VOwbjKOQlJRKVuZ/woKGavtIsSZSN1p0MOedvsEGNXC7G8ZK8B5g3Ja1OfZMhvcTkY3AnE4qRdEIQQSBMAZ9bugqnh" ..
    "YHc3Izsv66a4MvCXWlG+yW5SYBcY6o1l0Ywf5jUmurCpJWGQDpplU1MhiisLrv8wZENzzW6YywP528kDdFPcW9lm5JVdWlwyPjaLX1Wd9p2roQRiI/64QuUH" ..
    "pDM/WMMOQEEsuaKYXJrxUo6Nd+3lSRiV7KiokG4AhKyFtZ4gtOWa5izrd1n7Ax/n8Fgo9oUzL4vDuAFmq53LOMgQ+p5MqLyTk6pg2ekxH1+owBkCmxDGyi33" ..
    "IQlY4c4D3v/l1FhiXoSM+gas5QfsYrldRXWArzl/ayNkvT6zDb7OToM6ZbxvDN2+yIdCzgF5NO7kElaHTIKpkV8+FqIgh1Qt8ZGYfdIGSk5lK9xpW4g2C7/B" ..
    "KNkYbXAW1cjYlEFRVG2nSVSOqmKBEc83nBuuhr2tzJQdE5gUxQ8Hb1L+8NJvj2rjqHy023h6UV67hMUXYSMiqon/Kw6XPmfK42fcVEOvMJ8/OlHTuZyJo3ad" ..
    "SBiLBdasmTVbCFOVd/n3HXXezQ9bNzIYsF7RUNn1eVX8Rw2CS3guvFP4IuNXB0w+nDMvlVZNKzFItMhzFdHZ7H0TGDHgu3h84G5KbR5bJqi6jXLe+cphN2di" ..
    "xs7ql4GKejGzff+FqclSX0GArijQ2vcLyJNeAR3k41O+xmHCRD3+fFcjQNhDhk+FvNVmbi9FX/4Ty0SDj0mSAaMJK8JhqI3p5T0shN1JSA30vg09l1sliPOV" ..
    "xfykZmibHp+oUk2iN1Fad//Lv0WxzOpO9YwCbbyr+irW4iISOzsY5qwqUxirQ9YShQCZByFxpUOI0RVcVAaCt8VaYJAih//VFhxukTrRRkRzUX/ObG0D0smS" ..
    "vr8/fGiPzT5I1jJde7RCsHON8oTL57iv6ig1vo5LQ1E2OZxDbT5/IdMW7BPrWFXatwHOJK7hiUDE17eEcUBTZpK9RlNidZ5wPM7hgBtHmXVu/CmUkoWnLsCi" ..
    "1Gn7CFLICXN/peoOTozZmPLZkGF61DM+y06p5WdGUPDEwft8iCNGWEOW9zM5UzQ8BK0nAySIwNGs0frtbtMdt1ASAMKpnaOVsGdceg4qgq4MjR9tReV7i5oK" ..
    "An/1EcwgEGon+SBOmuEytNSF6VtCcKJBtouhQtk8qTcVwYRKuAY0JP1Rq2d9dNvI6/Ue1RwnXc1HvvmBzHffmNWhYGSkR5Z80taVclO7OBXI/B0XBZeu/jYp" ..
    "8oXKjEEXcCzYEbuoxBFXb5sGKJaLC82EE/AGSVJlgy4GUD0oRJAz0HBE94aEfcZziA0hltrgsoOntQOiPsnmPiEoOQOBPUH3sTcz9LMnIOFMtAh8fo8rUd9H" ..
    "2goO3L1Ncb7ve795SAowfSuebQmGc+sBK+bCo1VOGTSuFoBXvHyNvNTkSOAk4jofCRTWFrO3y7NlRj/mjXhZuy+uS+z1UTPZiGTCBahEZBS+F8GSFYfvo+4+" ..
    "C0Ap6p8zYlS0ToOD+rSjU7AOplk2KjZL/l4UqFpftwCbS26U2xdcK93cgG7fbX076FCBiOJ4uMmW5TCirYRYzjomPF703BG/YerZP5uuDw+pezro5QWmEf0o" ..
    "0nawWtoLnFyhl846szicXm9HJpks5rAmDtYSklbnXM6uXiXXxn9Rjaj1PTHXtpqSnDX1QiXec3abmh339smcWRy9++NHKSSmgWE3mQH67vYJzwNUqWXDkQel" ..
    "DW6pepvAfv+TmgFu5qTEb3sLnIzWA6NMGtmLi2OeRvPo/Kz3J7pn41mNXaeg3uYkiE2siUekJQkXKI7LGwoCheq2/7yxz5zMsp1QbXsi9gP9+7BhW0G9SgI0" ..
    "7iwCWiLkKKd4CbLv7HNaD8yTvnctvt1ze6iCLtCxFk42MWU6+PFiaFnZqPy9Pf9hUHurnRo7ujhNmvCF0aCvJW4IC8qEiHg+WzkFd6Hg+KUrcXVMdOp4ZdAr" ..
    "XvJilVT1pWSfLiLmfk6MBzPUAGs5Pqvly3TZN3bRXRqnHgJd+bz2CrU3IwT2bh5Umn8U1q5QK0/WCSYIQlYDMgrywSHb5mHD5/OeeVMlsIxX0TbnR4pAl9g9" ..
    "3En+cT8L5rflxSxl2jCrLWkY7K6KYxfVnJ+X6KqwvU9S+tcHpUziTfxNT2rM3NcVW9aQt3JX4AsZaqdAVvdk5FhfYFuRJ1J3iVvx09RZPvulQgzn9VQPKqvT" ..
    "rgU98PAZ+XIyyqWC7mc3sadnvjQ/pYUJhngN8PbQ88zrlrpmxcL9AdEy8w0aFebas0h/k+AhwVBVzJw9JShLxQ9+Fv/jonfiZsEDzVVbEHJELwxzLsRqUVTf" ..
    "7YnMZirawyKADR356ZUFeSY8YXYg5L4RilGwxJzxEJK2y+BF87/rqlk2otptoMw3xThbFjfg2Eqz4IdOan8cf9+82dPCxqpEObhVqokfsw7IlziD0n/GtOBe" ..
    "39N5i6sfZnhr+aQW6pGHNsWvfhmU05UO+LN4qUxorGHTq5EoHtYWfTdWplDNH1uqNHhssjqmjbPbzPXeiFoYwNo9aoa3/sWIhCnehFo/NDcRwhR0rgnLg/7N" ..
    "XbsU3lj/X5reVIlqiIdhyiRv0pcSQ7xftsinSRdBxOAeh4HjzNJKBoaRhmJ37ySoPI7gIgozODx2NS0pQw/Fo/zgY1lKDHLJ+NQVslAou012EiR0ufrZdbXW" ..
    "/HQbKCIM01GadrmMOGnmMMbYxL4gcSiVohHc2ueYIRXoEhNcnwYhPbz85dgmZbMLKoA1ikbgvTSKXKn2cWFUHSt9pRiR+qhOtrNJ3+wMLFTXvpCz1glgCvUG" ..
    "ZjeDZ4xhmO+0NsBsaivG45VNzyZ0q4ymxwz5YPVT2C7JlQGSOGXdbbW2BMxG1Qf4Rui+g/HVUchAYBrpyvf8NkExq/o1C0mTYSvcKcrqlFPNF0xpGHIBpOLa" ..
    "fszifxkN436C4mpICVqpZm0kqrjc+nZoO/SWYlOd4eVoVY5eqr4Zn00TWytWMSQucPi2H/6oGKqUfzFrb8XrJPbWgGiNo9kUIgNg5wAvLxxSPDqBlYRxMCWQ" ..
    "PCyL8dk0lqujLM5qse7+wKiKWFRfzINzbQCFxDL60lYrWCwKCLl80+KBNWNuAkdO+mv+DxriPRrz6SMmR9M1iPh+za7Fz4NiH/ZX8/G0DCIpVdS+gKm5SUPL" ..
    "4JmHHOIcZlc5nQiixstFnuIxtaK6JZeOX1lJCRUGGf6288P+byUm3PDx2cHEUsk+INRmnMdHl5Z81TWcxrW6OuLBMnayDqsG2WFJ/ExJz/WrNX/PaQS8RUMt" ..
    "bqv84SJo4Vqhfva33bAGYXXFhwTURNWP3Zd6ZgQ8ArDriSdU8YEC6tKUjjqhwrk25ItQ85I0D+eZzf984v4MUWvkBXB2fkjlDYw3I9gpEHVTnB07gZL9MiTY" ..
    "/hgsxSV/DFKuxurBj2bXchWW9mIJIUooxbPKqtIfoiUkvw+d9WtgGq/n9rPoTfz2kSg8nTt3lbSeFKCE9ovoFppThbZL6ZL/9oI9vpMTbiWw5YbSrUwo1MuM" ..
    "uulvm3EfxkaaROy1zNnnD41/W9GF1hQRn1zm9gObqPTyAWN/JFEAg1AAWYTnHwHHPNwK2yyFUXGljrY939mit4d+xQoM/Gy06AaAw9/86i7yrKfgleF7vjMf" ..
    "dfEHnSgMI1wecV52eYWGWqz52iQbXGfIPACdssTfKUuTDSyHaTH0jxHa76isGnmB6wT4WLfz7Ksxd+p8QTk2pEv2NE6jMK+t1Beeyf3KsVpoxmHbeACtrccO" ..
    "5G2KTxemNG6Vnary2h74mAZ+SA14CLt3VFd5oUbcoCcn9S6x5lelZUXCapyMJWqZ4/d44yzXvT9pV9eybrvWFbXFJlMD1RGLUvVl9wP2da6/2mAk5FPtxxDK" ..
    "GeJ+z6HJslt7rDIHUmgq+7UjHJb89a6AHDoBUN0BVu4Q5vj/Ug5rLWblOBsUmSpstJ8Ln/fyEt0JTvuR9lpoUPQbWls8JK3GyAu4dZ5hJyhwTnrzO/4XRZmf" ..
    "RmG2OQWsXghJw5WSHDyKZ2yU33p3DJ2CdNJANPD6IpNGSO5Ve19fhYQcVtL+jshSXhrUntFN6kZc0i7VMeFQIZus6jLaN7uT+9BDC8N8YxfUtzIf+nSRuDE9" ..
    "hjJWsP5fUs5zt58kOuyxAt9HVMZuIH8cKdhP3tjkGxS6P3dQohGCcGkk+r/MrsLVLVeycWy3BRL8stjry+ktejZKGPh67iFRHciDsZI6R+foy4HAT9zpQ99x" ..
    "TJzr+jjMpAJJk4jMnhLpB3AThgh47B0LXLtUUQrojLQfyCgr5KWhwnmmUbRZvUC921re2PK/13mHWOvHxmpaPp6MmcSyKEgFFVWnex5lqvoJRaZueBwOEcs4" ..
    "I1P5Rx5Niy//S5Gc/LGnI+eVyqqDi3WxJQ0aMEdJeHSVC6k9qW863iRU6Kxal3uCT1D27BV2LkQafSlA12wXh13Og9K5t8nR5knrVlfr+n0bsYW4Eg2kcPP+" ..
    "CCEx0AvDS8f5owPy+UbGLFJ+gueeyqeru3uP/eS8MbUr2/40SAzt/yk+CXv2NiRLawSmGt5N1VeTNQ9gTCtz0lk10sBbKKoBXUQ3SZfPl/f7iu6/KioZlEKq" ..
    "wT5HjNIDCrIeyWV29xrIixwCPEd7nJvGEzRJopZP9mSrMxFTj/XrcIM6hCwkTWPdvpN0Jn8Wx/5hG2M69dyNuwawIZLmvmZTvuGNts4Pgz1NO+ANIxLWyen3" ..
    "/x7PLtzFjD4MUKCyKqmqdItGPtmZc1N5pjkkaMf54G3keQqNGSlScYx6pF1W7qSzF22x2y8UDncvP3kk0WlCXO06WybK+5NEBnVL7OwftdcHcjHygSGE7Vpk" ..
    "weO8g/QbYmNtIRZOURh52XtK9pOCPqXfN0jsFjmxXeOzI3OyoaJ737Lj/pwPOimPDYaxaM0B0thbKA9pzt196tHOXG6ykrdsvRMAxLiWqdH/ml7lhpTJqVEd" ..
    "K+4ILHbKZ/7NW+dgX8myDOygmU0brL1aHtEpm8WIhcnzPVvOu9ubsUbXhk02YdAz0tewu+FzY8hgL0rs4gnWRXvB9TyTDptf0GuIY5pcwp37yLNHd6G5qVCi" ..
    "5NcO/1jqWGYJHxSF01Zj34fGe7lHAZf8OaLOhoRjZ8O0vxd4uH8m/jx1Y7m1qempOK47BWwQQt8+Ed73olsdk6KblYSzLNpKFu7MQ56vRb2YxDqvi2BwaV9Q" ..
    "Jy2KgivBzFu71P8xkJKlCEAG2qlTM3OVMv6+WgukpOZvE1pSoPLIJ2nByzjk6+0M1hPOAvpV1h3J9odb0WyRSik21XnpF6EdBSjHpQzTqbWi5rQTbAdtqHgs" ..
    "3DauFR36mNTmxGX7hQHHqIF8wQxcotzksvaRlSPqPkXWq0snSnc6U+Mj28Q2aJIFOVI8A++T7e+FckdaBUT0bk5KrfVQYWI0gPZ1POPmibowBa/lLaMF5QFS" ..
    "P4c0I2amMW3wUHvbebeqb3qgcb5VmOaDzdeVrTiLvJZ1dkZKz5zv59+s22yNsAU2ipckbQFUbD3k4bnG6XnHuDnefFhw+rJq3T5sfkCmyKOqrVtI6UHcYZ24" ..
    "QOYKn5VN9SBN/e4SElZoqNjvMvcCYCJ//ICBjO471OMzO6xg5hHTT135XidJQxISCl5PECXPiNn0m0qZfjTdUOF1w7VZtoIvM7nJHS/s4Xrevsp51rFNzdOU" ..
    "b3QLEnlmxXUQiP07URuB+dHgaKlf0rRf0s0G8wjohau75N4Z0Ov91JTKJZT1T04sFVH6n7d5N2jHVy+JpIAYQXwy5exuw+mQnFviTgF4ckt0/wE4owWrqAaj" ..
    "Rx8PQuNe+k3RXBwbPPhML9EwNP52mGUqilBUUhnVKr6syeJDJDI83qk5ylBxTnhHNNbxlFApDnQ0Oc3rDU/AshFhDElwASl9ixA1l6IIKVgLSPxOX1ZJBPGe" ..
    "Z3aSt8k4PUzyua/HEIRy/AHxFLdtx+4VYoOhGvOipqb2Ur6Won7h0UCmJFnZanNN/g8roqnxxDFloDIxgRmo4Nwh/lf3Vry2YLlplpu8n2HIG9+IHWvw8S30" ..
    "i/O5041DKgfA6ypeNd2CoVWSCUrft+paBocF3cZEDNBj+X8L599K7/Udx3D6xkYGhYCautUP7ej18qFfbtnnIW6Ccnm6ZCaIDRTvPJ6uneZEFLXZa8I/b/Z8" ..
    "M2NW6vLmU8OTQzXYtxu0fskGeNLRHnrpxGi+Bj08GlPEt4V8ID3tkbxWcC4vN71xXPycw+apSgmNE9zn4obhe+zlK+qgmnQplGYt3iBbuiZXC1xZtEXmyW+P" ..
    "xgI0MAOE4J2GU0Ovm5YAynA7Nrc7ruZXkzPDxC7rjpQwKf7LFz72teJujkT1TZtvK70hoC+2kBOqlqcssTRISGCKw8L0knHfLdpXuwZVbX/78kls/r8IY9bG" ..
    "KS46L53sLAgIVoxVDkn/B99q4ivVxmxTucls8D0mvh2pnUxzIiQ4rR2RDyKnDM3dqdnPdt3eEz7ARG/59KXRrSfweO+37UMAlGz7eFhZmzTsyln2N9mbJdD/" ..
    "xNbXKB5UW50QMOqahdrOB/jy5WoxHXEVzHNaXfbjkmzjhzxtic2PYIemTAt1aQe4xFqEOuLhu9DP35nPHVKWcD2FvshH89dPlj4D4VG+dPxleo/5AEe6oA7D" ..
    "3r2aDDVxYVy0wvnjkQGuV7agMmLdqgQaQmuYXzjJiQAyFN1lu87OFffz9hv3RfLMEgV4m9Ts2D09bvGtZOAqIQ3C6g4WzasOiz2j1RNfapHQ2aG6YREx0zWw" ..
    "Nnufz7XmJv4H0ECv+4tM/KwhV2SQxkkRM95d+qEAMMSMM4Cn5zIv8ye/NES+DJaU4hVJc8GmZs5ZGnHRciKsgzZo1rI+1owIth8ZEqXO6227ortINCOp0gNZ" ..
    "/0Bvj8nQIOpdkOJWk5QY4zW3IeVZjaJFsaNxL5MkGE1TPgAbT2XTKM9ZSqrVK1n058UsIxYa2/oZq28hHopdlRFCDfI+FSITcjfjXQbOiZqsdDX5dUxOGB9X" ..
    "yheQuWYeqsYgB/rbbW9QfHCJDnChw5TLX/ARD+IEaINn4JUCqsOlP5CahMUwbUUawTmt8YYp9NmMMVrSiqGUlDj291HnPxgxyPU5FZHZ1izJPMSsuF+FBKTi" ..
    "lkWFIw72ldOX6pINOHvGMK/Ln5VZxkUWgNwZG3vUECgqTFTEOBi1yq+PT5OvbefU2dogvGD6JTLCSK7hbBXcPq3gUX+8udKr/hnV6gwU1veGB8i4L78MwY7r" ..
    "A1jEGDqrSnH6Tln0Ij+rQzRVqYacjOdDQenpB8j+nOq0Hyi9V1YuJVsPFKdK27BLqjFbO+hLpQvWYcbFti2i4liMdKdd40OUfq5KtsZ9WkCF82bRdAfLNpBb" ..
    "PC5ydRwVf+Br3w7f/HjQAtIj5RM3vll8hCXksUfpqAFLJb+nFmuIQw10XLwomdwezOKd/XvdPmO0Mn8h69ovs0+aKbphQsuzrvdJQeLlkc51+agbLvDUCZYH" ..
    "FP+pQB6q+YyU0uR9+AiGW2v1/2TW7iWL17kGdNe3kvvK2kID8awbcHst+GhT1c1FgkV4pyXCfTX4xKfsMBj6mAgwhDbYGerFyMtmLVr6ZtKN7TQU8RNPRWSr" ..
    "gIGklqMcz0y4OJyaz1sq4ab+9wTIT9cSGSEHwadIem3Tm7nY2RUHNSxz2jlEsfcOw/rgt8L94T2etV2sTofwt6ab8IGYbyUABK386AZ58uzFH8/y31JzJWUf" ..
    "P2Orlt6tYIwuTB6k6Ci5LUhT5OgLp5b4O5MuQSPKrRNn5AxaWTPYxlfIYBqfKrYmagKEHUd7aQAa7LhyF063e9RKi7sa7hKBs2EY9wIR5IApWMiDoLiyZHjG" ..
    "9ACChn4TM6Bd3i6nqsaopd/EOaZnzONjazd/iwD4k7prSph5vG5PobLJDk+vvCoAI1qnmgZNBIjhF+4Tu8qN02GUlSzw64dp3FCUIMWTi45EoFABcItCjK9z" ..
    "kg+Nb9/bC7LI1mNUhj06MJsqMqCUUMLB4LyeDIELae2vvc+bu3Fb0vYnJxkhj712i3z0m2ZMC7aPg+5f40Rzb81Crtf9glFVICJJuwkizHTUwcQw7mRbTnlR" ..
    "bWWU3wO1Ce0K9niJ6VWfLRcuwzGVqUq9ATXI4Yjgz1choSHKP0Bb5R7D3dshlv5D/bPLCR+j9MggwnY0kKyjFybiXCVZ/BZ3S96nwD9XNmMqDKcywaqBmrqQ" ..
    "Hz49EYFa8ZL5YKkEo+Z6XijPPlOx4fdj+HxOYY024+Yroht+CJjixr1fzrSrESilOxEqZWj2kfjsiUNiyRE0tQQv9zVwY5/xVofSErO/26jsS6/wZfk0oKdI" ..
    "aFfepqPz17B9PDiyypCX8BhtUKKaL/142LFI1LLggmbAxQKI5Ss8oVKYno7oRe2VCv01/aMnr8ielpmrwgU/DXx0CyNtUiUZljcAs2BuMHLrYlFcF1spGtkO" ..
    "C53GGmE3dqSCT/4ohlFYqXGqDoLVot0AngIuRMD+XPCNSnRzGmJjumyTgt9sWTctA63IRQG8I3rZ3eP1BwkYVjF844HNXkq3+8/3ajQedXGkFPpK+s2tO6Z3" ..
    "zHNJOp527vPalZxYJcWA8Pqqtt/+Y3p8KEuymvNl2vWPZSorilfXaB/UB4QUvvoNW6kXhnfParlt+pAbD6tN75yYQghB/OBOEAzr9BFsL/nG1GetWGpQ8J1u" ..
    "bGIjJ2pVyXYa5WOVncJRwB7snMZINzvDI293RIp05NSGkdtTVVS3g95TVBqoRiWq7ccEje7Rape2w8Lm7omyqhlPQIgPCD5mgvJuIJCONIBd9hgt3nxwiJd9" ..
    "hpBfKYBepLVpnGjER5ZFTvnloQsdTdTUYVhuFyh8DLlZvvqHvNupKZUfFYtV1JurWDgQcvlzkzfaguXS+ZzspZEwOm2HbJya8YKui4Ldxrxf5l+/jRm1WHKc" ..
    "vWFoNExpdfoKCzUzJXgaxDPKpXeQx/7qGk7DLbZRs+O4aOZGqMzWaTSGDx/smmpwHNqQy/gk/Wg/6zLnbJeVV2s+WNMtuhB1RYnl+bc0aVznb/kuffGuMv6v" ..
    "K23ckCk9+A7tem39xTFwCjQUKhta3iCObNeOb7Xpb4lsBoaeGg9WgNYnRTLThdq7KLdxmTXEsw3KHhEqYIsy8uDCmomqB/pjc7dvPE3dok2ByUcuOtMA6Uo4" ..
    "07CRuTphS/j9JAtriAMe+Z1ikvPrsSUrlT0CPhofJjvnb59CWUb/tfR+C3r0dT/iQy6jwRO3WR6ULDZjyzZMj7+dRf19wNOPgKytkRXdy5roOOmUgAXGbU8B" ..
    "h+rjNAs1KE4vK0KKlEq3v5vK48MeM/qNJb0aLGzIN7hGinWa5um5p/Kpe0bSiM0qOHPqHmtHxRTpz3wzaPcmvgBjkYOwK2RiRuQe0ksrfjgv/SLi5rfS3bjH" ..
    "PS7bQbj7s0P1qTCCzSZY+RxjfJ1HyonGvGh5hlUgkaPVKi3/a7NZvjeuUtHMBwgT2WCiqsp2jhERdAnZqI6J/evoGiQ53tIHSzrgQzn0bTTE3WKtzZaVCYOh" ..
    "UV+oYwVjuqhdJdiWVtIlvc3b/XAySnv3hDEP2YMxgqCi9sQ4n3ROuSUByO14HlmE6+0Lg8+96D8jqviPmEKk1rUqMVPjngbol3RPOvOsRdM//9Xbhva7JJK9" ..
    "rhp1onixY9tb5Dp/ldP6FcyGArW5XoVaTb0DLRzx4fQqCE6Iy753bfECl5EwAjXDgA47UthBwyfKdKfZ12/6oXhTzSdOrX8yri3ivHzc7qTP1WhINtkdE3t8" ..
    "3BiamDbldWp21p48hKnGUgpNAKYS9PyRByx3T2oW40NjcqARy2aIJZHka5AFqt0zOWhNLdHaPI3ffV8XreRifx9dHpDKl+wZYrphfuEm1hqNSADmYn+/gT5f" ..
    "BeTOD+8OOksNO0anh9Qw5Dwpo2Q09qftRJ4YkknbfkD40wNIysaSNw9mY6HFng7i1gCkMnbHfny85OegWlooYokXxhU06rQWDGTfMVp58UsTRF8jLhNj1sEL" ..
    "ACJvHpjcqbKHhP/LijIVEhvDGAtomJ0P03NSKFdUHEtLWbfn2JCG2u5okUqJ6fk4LvSNer+8Py5uy1mNlOyMQjl+7K15cLwmgGBPwXbqUw9ovlcpRxa/RHN/" ..
    "nhN4krPFY1ER31+KsqoP28Jtykr4pTTnUoy1CwzuwlFOUM/QBtn8RlAaXqVVS/Fpl8uKQB/1E7Gh+A9TQq/SQo1BXiodH4euRdzSFD411GHS8CAvNiOGGSQx" ..
    "qNQlEyYd1z+jcwc5Tma8NZfOGwzTBvWdzGDSuHQ5WP7XnjmJu15Urxh7dwy7vv6vUmWojGD5YoHAF+ELlv4gSVblgDmXWxFiIByHr53F+T3LX2KTxMiF+0tG" ..
    "NC5AKKA9RgZ4epIvZS3JzczbHF3u33EzmQiKxNbzSes+wT3S8ugZzctfEpX9IgaSbiioFgvP5ZUtTjNKDbPVU38iYgE+lQc1bS4ydGsvs0h92gQ923VCY+iX" ..
    "cM3WmM2DoRndAUSZPpcX6KbD0fS8cYu+SRszJkMzqV0AN9nYnJRNhs4MBVarhPEtCWSvkyzXwqWRfeRUGUz4vH0q7e8QXzy75qTGPOjMmQyTxLU6hp5YiY33" ..
    "hvBK85/NVPmkibSSZr859ymPpNUs+mv5y6SLHpDLI3r590e8Jrb3ZK9YJTP8sQNnqASMzWMrWuaXLUVW3fTKh0VlzWUJX1ln5n/CjPJ3pcHGgTd3UJvz7PL2" ..
    "wZ7QyrZ8NJOItUEwIZHWtIiJjdKa+ikBEXK9RlUvElMb02hYsdWD1noiVnVmrqYDNkZ/6Ct6p/1llaNHdFmoDq1qU+DMcdGP7EzUZuGcNwiTY0wZqOM4bD5r" ..
    "87CKPQGyixx9KuaOdI5z7HE9akjwMKaD8d2P0sfuA6qXLfqAR7UqZxVsoRS+ZjEszJBgQ/QR7hkvy1cL7tX9JDhRmRoIoFlmAtQSPrL11fjuhqwVua6yhlut" ..
    "Z6891rZGzGjZPmZscAjbilPOvLDsV4jve2KK2pekLfFgF6ET2tGcNwaEJGmPhiwoCm/ZwQWfb9Nj22Gk84w+gtOADKwTd1RURwd4lBLpLlB6a7YEHdd3EicZ" ..
    "m1qf+iiy9pcSglK7c90ehMXZVsA7b2u0ysJrONonV9f8kzG7y5rVhF4y/ZrBdi4krrDMLNoKv8/dsF/AGkEQ5tPkB6TyQZ6cBvh0lKuG6UqIhcJgHu7DtzSx" ..
    "b+tCgVBRrpS8rkVIk8rnOhz1qlTlBGUmAAGmo8f634xXd0ArHT3VOMto4SD0kgLHW/1esesz7JmPFRL33APxLUNOQxLsWOo7GK6AUjlozEPl98TP+Wa5QWzY" ..
    "1gA5bobbsQfrLmOIr5P2pfvJhKKODycoFimBWTnbO+rpPC34hunW2IY1FK/e/gE7+F/sDJ9UKUwOETlPO+l1EMIbNUG9aVTEeVVrPFq02uvNYVWePlAA5m3t" ..
    "dcCtV7Dtir30E5oAvKws+MzrCUR6Ya69C8CZDi64b01eVrMjhxBJzxnLbrPBjx+aB0ocjKjfXQLXuBDdm20eJKRaJ8jkM8IFRUTcU2zWGt3ikFcAO2MMdM/6" ..
    "DqFxGgE7oxaedGxJ2p2uTo5H5f3D4855GpDucqqySvIac7zwSDL3GMC+sYoR39u/rqEDRnSbysQuDxvzBD0ggUmBJbNdp9LzLn9fNKxKKocpmtxL+qpFbrmF" ..
    "sqnHzzAobaWWsBVFROnEJc1oMS9ZEcO7wAfdGIdnGaUG4ojFj0rtSZRXvClxEGzX0Zhvv8GdrWL34h1SnoMDXeyIOfQu6PlVuylCJMtqYBEB7Ir3BAJ2n4io" ..
    "c0zN4HER4kjyPwZ/ldRFIBxLNmDl++p8v6D66D/kupWLFufDnpJVhQhvBwGORbH6mKEMa0UkpL42OLcXoBHxr+NZ6DGcWwQ/5r/uvvUJ4wihLjvwJ3sUTkoB" ..
    "oDvrlhnZHkhLQTUq6sqfA/LT8/8TE+ctRocifdUfH3uwkbbFfUVz01Mmq82F0/SZwo2MABh6z+dB/W+5Z4hXC9g6BYFMlvf2pIDLBgmzG4WTgd9mvv0uF4zJ" ..
    "hPz0E1lkruGFki20acbJUtxpwPHKPAYBxuIMlkHz+BxFjXxWBSc8Pd9hKcHGFXACHJ4GZcVCVMvomzrpeb/ltD2Y27yhAyDYsojw7TDrYBVO9rLxCKgHMTq1" ..
    "ga7Bl2xHaCmb/1CXNdO1+uuwVEIJhtUDNO9MM6QUjgK5IkaNvkub/Ik2u+D7V4YqIFH4f37HqvUnqOUijEXvY3kQz/dYV+52GQjsvoKux/8VBZWAC/0RP3bd" ..
    "0aBVGHNbX3s4xHPSNcg1smNhlVVnNwO/iznYDnb37V1RbRF9L8zlaEX89Gmmrptzz/Y5zL8d10d1aUzUyOcQnmAugOSMMsaa9fHJ8Krgo9/jOj6VRgV1ejto" ..
    "JfH2jxgnpgBozXgvT2xOcj73OkNAcVlZQuxxs3NrvOaGmZsC3+Tg4cJNQBcpz2SHUmerTUM3CrS4YjQ5xWNVcA39DtORgxCePblV8nt+jgaUBV36ErB5hNIw" ..
    "loEHVBFAmuEEGCl/to1MYgb0CM3zM/HP0vMG/hw4d89Af7xUbCNJlzjDxfIO/6MCm05MJnAQAosD+01RdpNgcL9pT7yDzpFmrRV2xTr7K0aerS8LI4kQf/+Y" ..
    "BB7sYXM7WV6cBUt/Hdkm0vvu9HcfgiLhJ8Ugnt01GJ7nACAHTi/YEOfoqhh7OCMWTTyRxo1Xt3Voe/KNZdNSTIvo++bkM2DJ8afgJm1mAGyfm0Gy2E6yBd0i" ..
    "j3vr/7MhTyvElEuY5AeQAnTnCn+MxqxopceE98W1YSe6I/nlpaCCS7/+GubpLGlhCv7EKGVL4dvyoyz8rmegNw5snDGM0p+VC8gNbWvP/kM5atQQlJeHLk2v" ..
    "fyaTa5e9AfweCD2bvpoSc77L7EkUJYGeh3D9ehDmA6IhfRsEL+Unq06w1n4a6S2cgAWKYt7luFUDtAai7QKvUQTjNmRZCkfP+yjIyWBi4hMi7w5EPBSr0pn2" ..
    "/1p6hY6din4cZYvgZ3YqngmxgnKbQx8i/LPVzI1AXgnobt3/hcigtRiFbsyqTgFVnVkvjETZLTNT6SmcaIKE2r8AOjkKGs6TgBKUANXxqjfpwo9K1MdA23YU" ..
    "0E0TL7jkxYpwsJbqtJwoX7vu/5TkZmDzkuJm58vB6COQ+u+oZDb70ByJyEyzAzDfdNDYXuvTseuNCPD0pFH71Rtsc24bt5c423RrqNN/WmBg68SOiVm72133" ..
    "qepMQIHNTp3T3pH1Tuj1ASbWbnKkkC698Nn9x39PpyW3OYEVKzhPmN67FIBFEWcsDaaMWfYHTmmZjvt4x1Mx24F3AL5wc5O41+niCd7by8M5/spauyrdQOBg" ..
    "w/fgDOW5I31sxscnTscqivBUf8O9eqSl/UbpJ0R3qpExSVG23TE1AphLbJ+3So3Zs5NHL4M6RQezwqSEXe8WpUtSi2jWZ12BpGS1K/A0SF4SrHnAwwPrhJ7F" ..
    "LO7zHlYRSiZHSn5Dt11oDl5BI3wnwD64p+3IfbpRucS8ZVHfYf5UYvbyGtFkoMgnbWvALnpr14NF3s5RTkdcoJTXxi7Bo8uLVc7NyxpWUQ52qcmLGj8Fg3Wp" ..
    "yOkWTya+1MQIjMV6XEtW/Oyn3sC8VYY3qMfSmSSx7S1yXpK2wfcTHC9vS+zEMtit6x5W+uTCrNOPCfu4HbcyXDBx3boyiqvnayi8QPLvtzLhAUs1cCtg55Gb" ..
    "Eokq8TarQ5r/tQKyKqDxGd1nL4obsMSyiNTvTwTdUm+YZqCYmiRLYwtrWbNWeBvEjmZfFjXLv6+KAyLw2ZitNM6D1pRf9RTcOmbofcTuSiFUwUvlP7atZc5C" ..
    "WD9TNfodDEYyGlE4ivQCEnx1nuyR9faR9quCOZnuU7MgHjMjBN/htEcMD1k5c6eOzgy9UOp7vETbuFtihYIyE1M7gYf9Rz2TkLwXvxVaCB1IFFMXVKuz5BMg" ..
    "vrC6rWg9DoWrGIx/EfU7XXT7nXxZm0mR7Hmppvb/i2gD4n+n6SrNxgUJHBB4RBaiTpx9fdD7pgPVe8GokrR4u8C/FxoseqwE8f8DS3KN/VUo7omtGjzc7rz5" ..
    "A3ol+5rg/swxd8wO5ipEoPTdG48n0Zm9JgMN1Dj6pU+u0VILzdgXnWcdG5h3d9RywHCt/ENrgwjf/AQNka/iJeTiRqfikLcKjtjGsbhbzoYC+WTMU1m454yG" ..
    "WefKjnHdqtbAU+j8E17EYSYfq6XCNhcP0g1xeGUh93KNYPppfdf4AIcMQUcqaBz3i5AVJsCyO01B2GPF3/ak8pSQCs7ufNUAvx7PXNeenxxCT/MiYXIGHGb7" ..
    "0CTTsa+mPv2/o5V7BBinHSNkmt+EkqZtrmLG+cw2gSGA1SA97WjkRet9nqwfGfAS49v+lPouOSFNYXgKId0jrgcu35W7YDuMG0L4S2tDmZRAQRHOOyCyH/2s" ..
    "sL1k03fd50EEetQYsFNUTGYD+hwis421Ug8Obvzx3Q0hRz8lB8NcVgTLigP5OP4e794YP3m0UhZnmoCEwV5KH7X2Mfk1Vt5sLQDWR8o/j2Ew8DmTFUCxyiy+" ..
    "u8H63OouXKSJcOula9cE4aKGX/01ha9vZz8Ut2ApwfgmzQd1/kRAAbWeD6T33x7t+8YYeHcirn5rNf92fv4FCr+rr2azAHIwSVhb9TZykoHGFjQ8upWZrr8q" ..
    "oCCAOE5JtZ3mMJ9MSoP+hWUfpDViZEA6QCgG27r55z1M2/jkDDgtg+99RThN2HBvlEg9wEKy3eiMbK18gt4/cWgsIJOiy5ly+TSwKGquuNWNmTBcLZpwNyiV" ..
    "qoflOKR0BnZBsREe8f0fg2krhVJCyxLc8Mqc2HxF5HK+H1m4u2dBalSTIItcqV+PnDMdTm3rfzifmgmy4AkN3nM4lBCyyX7P8tgnV/QOiTGwachLfQf9vilU" ..
    "Ydsx8GZR7DzZDpf1tLhog/Lr+H+XPjKd9sBmDE779Iifen1egpsTnnUf5TXz4aSBtimLYNrOQrRGgpkFYDOy2zY9BPJEroTKRsNAf+kqGl4VKgsLPSlIi+/T" ..
    "JR9LyuVLI+chtkWTt9+FMUyqQQASixUCm3V4bMADfIUVQVYNlixHrn98QoXPwov5gBZWKgQ/JooLvDyHY97SYDffIdSlND3ff555fIRZtWtjPErvzvROV2+4" ..
    "81rS3LUm3kafBZpodFHE4um3/apdFqQ5tvOslxt5OM4BMBCJg5JRd9YFFKm3wu4ZOkYY3el0S+6qu3382k1+8sTQQqXbG4OZLoX38fw5s5PqYdHMj1wW273S" ..
    "Gls2+QbiW9ySBbeFXp1hMRPSmUJrc9u1ewwaN6vECuh4xqa8ZB7AQQzY8SuUQULPI8lDyVX1G/PIzsjSckOziDtv7zhjMOBKCnugWsBEdjiqUQXCN/gzd3Ve" ..
    "qJBD5UyFIzhkfrXqu66S81Y04v+xk9nFCTX7pWWMzHFlyDgO9DGWTVwcwmD3kPfLzB3r09j1huWOWg4y8vREYayJQGs4PCbGkPw+jjhlsIKQWxs3JhVFi4Tq" ..
    "0hek7oxJmBoMUAbl1fnCy3crl4q9aesdFittUx2Nit0Nx3WPaEHfzAN0edGdI1S/7ycXhqjO4W1/Ph6fBPfq0JrN9HRoD/tB1RyxDqjLh6TzPIrOGrhRqj3K" ..
    "orTMxOxRZNjBzZOiaWCcLoLR2lAvTfmjsRPPbZYoT6KaWMAYcHYv2iWjAqYckmA1lrfSfaYQ7ayRLQAcPQhvFfE153INOuJFOE8C/jpg1HpYqo2EvXGIO/6+" ..
    "d16ktTneEBAAdgqCwnKb7L+RS1M7vRWL4q7IRKQAAoluquBDnkkMxaubnNraAp9d4aMGmIxSRqHoDXQYxj6eINWOFnY6B3GGOIxN0PQXJv0+JrcZl+OAJG1O" ..
    "oyXq8SDiLB8jOJcoWU9utpsKlXTpJGDPhOI47UtQNgdKIyDP/J4onvbPQEr0juakzkfVzuK2/kLBs5plDcRgcCZMOijYb0ppwwbl9orbBoz8MO6OHSIDpnHa" ..
    "Okjocd6EgJLCitSjt2YodoX+tVJvGFZpUi8lsUjioq820qXLuj9wfe+Yq6klJq2YejU+ku46vszE4truE0QkcqOyd6vArNPH9QnHJueEzTrPIMqQ+/V812yK" ..
    "i3Q+DQ3q3Bl647UsLAZPRbC093Rq2Cm81EBHTAGKkqZNCrkoKyxOL3bMgn9bZ4DEoEXVXju+mVdibw0uzdyYqyeAsY91c8G5zf2AeCAV19h8N1tE1jQ76one" ..
    "yZQCYFpHKdiEBcWVJupaU5SUR67O1BHuPHM308Xjmr1Yf9jMGXN6aYU1J8W0vUxRmFWmq6Pd49naNTo1Gl5sjlA0BFrCTlI8ZSTymorv0Xyq24MQxDqWphY7" ..
    "SXeFH9MRKv70iM3LA6fMfRC/VdlNHaU4dlchrPHlH0JjQhhYkKxIcZKlYCuvSQo2Mgq2/XLuiYCg9GV/4eFNJR3hW/1UlCFmuJebXf/ffDdVzWp8eSDCJA8p" ..
    "/vySPBU0lvMJg/y092YVfai/lIB4BSI/1LXBchR+fdVt12iO5+dUEBWTan2PHTtL7uDhEhFohtA2rbgZPsi4ByeeKrIJiVIk2O9JXlZNp8nfl/Awfk+Kgke4" ..
    "jdRAbvy89SIMP+WFxKVVbk65tKuLMTppkymh8vcWRz7KzzLGHZIX7TS/YXf8xYhtrr/AGFLPNE0Dl7aD3+cNrFyd/QrJWFCNSqfR6KM0DC6fW1Gp9yEHYEMl" ..
    "Xa+XTBJbEc8UUgU5zgMohYdhLbych6A+Q7PeHOOvTy8/LMydJiO8FZzF9iHV8PlSXfSVEeA7AqQmBZKKgS46EP7VLaE3XIB1+v4SeFGPHaSHbEEVu3lkEr45" ..
    "YYIatk7dCgrDjQx3UpyQnynlYUxZ4RBNB1vYxQbB9fFH2M0Blci+OP+bYey6FU8roPDLfSf3CaqBA66QO0DG+fT/0VlAaEal2Zph8gZHiFB3/FU1AzxlRMZs" ..
    "Pntso4c3sS4IoD6xAAAAADF2V25C2qLMNGMBwkM5oDGiw6Xi1w3xhFq3e1ukigSH2T2N5tfwaBSRaRJiaACzcD+5eebJoP86QwcSaHJRPu2dYombfD2Je82b" ..
    "VKsqzcgVNBMGiXg65FixF32I7SMomQyjUM99wHfrDjo4csRqDxOSzsZrAq4+TZQ/VamGoG4zXpH3c2FBF9pPQZKHEBS0dfR/2ZGKNJFmR1//QQzAyvr9OHBv" ..
    "kySMm/jO8ePVDy1vFud2qQzaInqIB6DHy0wYJ/aDdYO4ffseBUziTNVqoXz3yJvK5IAY79M8lBmt8QNXTi4+n6l783KzIsq49iNwrvYhjOns3CbWBkwW0IAe" ..
    "eLBpO5efiyLkl6t1PoZU1PdcBdL/1aS/3HFoKGw5D/OFstHuSqJQTqvB1StbjHS/Y1xgMFuV717m4esr26vI1laM4xQAIKCjFPBHju7wjmfRA8lqPOoTSHUZ" ..
    "eVUB5n78tB+TtjVSb22ZPwDWmGLLM2LOgeI95kEGNG3eKv7cKGkwhKKPwsfbXIm+dKePhD7f+GpPOdjCWA/nh6eEaJkTcZLN7ogAhkfFEQ070XkBZbEtydMA" ..
    "BSZTZLBbPPcuoEYnAnl7XFjAOsc20nTz2IiGOfWwUYIG3kQsw9LPL7AX+cuCsWdwxs/P6YJ28QNjjMohisdIFtHZeF9VzK+vSCVu8YSEiV4GyAhQVrxhCT/X" ..
    "yle3/N/9UeiLT6fkZgQYUyNexhE+7D/8+LqWGTwUNaT0bTZ4OUWU8RJnbB4IRvBlUd/pRSQDU2CFepN5Jaq/jcdteWWBY5EHwWkeQP/TWnI4fyKAcEY7Xu9r" ..
    "lWsxhphSMmBkJY+6MwRbigX5OFQgyh1/TNjRgqowvEbhdv0f+ZOoX8SQ1eJmXXVSxNVX97SdPm4b3kNJgVAWfCz/6UXWKLGEamhIjNc7A4RrOPvuC/tQvbaW" ..
    "72awo770wSBOt24R8TlUQBW9oLnSYvRnhGJA0VoBtfiidf2br78vXOmuYtLEsEEdBiUkmEfl49jsQGAfe872V1KjF/+tcH25Exy2hE/2T3LpxTlObIvFnEdq" ..
    "kq2w1SJsSapMtiwqWQUcO7bOA+D8dKaS/sobKOnqpLd46mBX2ePuAR1Lg6O75+1ZJhO0SylPjlOjQkcbNkkfZtyq+qNY0ra1216/opvVExWrhj7enwPtOlbB" ..
    "ThSgXfm+xkQaaDd4D+9GGq3wGGC/yDMooC429HQF2Jje86a/Fgy8Z97tkdh5TEUIPaDx/HAHdEzPpnGsGGGyvS98yFUKJrZubHx3JL/fwAAAEnAyaHGQj5EB" ..
    "RkOZFJUoXdgVMC42nZl5a6bPyfoXWpUgIBTeiI5XwakIbIBVSz5UuKKQbL7vfhAFjw14S1XyTw6KFTPYG9/ksDo0BTdn11cLuj9LWEPCbGEPwo0Nq6dvzMQB" ..
    "w2JjNKJfPc8KYp4SrDfr5rg/ew3yPl1MdQL0a2EjKKKTEuznKqt9doYay99DAsY311NC0pCe7+RCi7ZvwDpwBOXr/1QkXkYEYuG7GAF/tMszptz5ZuQZAENZ" ..
    "7ec+RF8HQ3HmL7vrUFo0hBCubMn+Qrqd1gdpOED02xl3MqEe7FpNjD23sQmnYz994fUhu4YI0TTA/mGhrNz0r9pDsAcvUxusoNbuNOg8oGQoG8ftI1Hl52tZ" ..
    "g2oIiHAqToNWiQG9KdmGWxc9Cn8lgdbCCYuHOxrAzcS5TXoc00SSpy4q3AieWLlsa42rdBvtXcPRUgwGLvF0/RzZ75IRbs9d/yNfOoPk54mtsOUqIMp1CmK4" ..
    "TVQbEHjzF76wXESzFsLXSbkz+/Fu28m/sFEzsP3RdnHhLfUcqBxvFNXTrzonOSismIi33QqGiyk86gCmWlmo80YoxT/59UZ4I7YKLHJrBjZ/7LhvWs5713E3" ..
    "fmX/8jtV5DnWAW+LOZAHsy+OpoTRdHXEn6qKMTJDx4H2fvjrbWyLphFtiwDUy016ENQvfcennVzULYVR6MZGGc3uslm/3iKIrLy9gm+3l+X3bvUO4N6kTufX" ..
    "ZUU0HeGtiPX0zlkTiK9cT1WzHvGA8X7H8NcoeagKiicoyQESHDk62lmmmBltUTeBcnkHOqNuWDm2YP7CVEtghqBY3SCvUhMd6KgJFJs8uhHHBAc3G1HSAzXq" ..
    "y49J74glr6MaZtrlVz2GLiwqOZGojdp6PsSuIBNq/2g95zirMd3lLBfq3mAIRqZ48kIOrKXNgD+7k8meBD7UAKOrjS+ecSRPqD87uwPN+c97PB0qxUD6e3WB" ..
    "l0K6A8L1M8X65WkHbQzVFHY0gLdM1I04YALf32K0p7/g9psnzKTfs6035ZJjMAsVaPxb+sFpGPTZyL9nwAhExqivp79u53L76tvyUapJQbTncXjNEBWez/F/" ..
    "YHNhzqjH39k5Qc3MImGyCIUTmCOcuSuyTwupYroVtl/F0JIwcFvQ19q2P/amkufz2OYrpy3cf/58fd2iM7tYfYX+iFM1Lu5A70FDn6Md8frQeOt0/8Bvh6bj" ..
    "U1imLL45aN668NLQ+68gQ48iXjPYraQ5BBrMyUo4g6e8E8Cfw6SPhxWi5KhzXWJDhYCvyLG+2LQfbxc35FzeG6E0QbXfw628YEDcgwC5tRkEeyLi9ykFZLTL" ..
    "wAwuNQHDM/8tok8pCsQkX2IC3KnliOvTEFq4J1ZCWFdfrNTYlvUqG7aS0yr0hJEUA3ffTI+6aNjLwVTUlcgMBl428Y7hJDhYAnrVE2ij2vHt77427I4OCr4T" ..
    "tPKqwebReZiyj/iAy2BQJ4SoV1C/KnXah8uH7IMyTczZ8pT3QKfu3endH69yg8hH872oRBbCsbfPPtXQ1UKDOsAsQFp5ouHxzkstL6iFUfFOhW7zuwgmemsq" ..
    "YCO68CXCTo/kvghK1jl+lWBd0XuL3kv5LsD4YXsbzMU6vxiL+xJpVdWsn9Xh7ct/k6dwTo7W0GbtWuQKOP95gfv+ybh7hfIqEzPmljpM5wX5TQLFLH+nDtAb" ..
    "zKc8aOMrIh6qTnVq/8f166OwPEYDx2xzdWdrq74ZL+S83OoXmp5e/TJdHIH4j0t35TXfYqWyfPq9vBz750QXCCR0y3wDkKZD9hGs/bRQwaFzKoY6qvLDLcj3" ..
    "/8/NgPleQ1/nptCbuzeGglrx0sE1kQaH4jRTyvmeAFKio30dVesqCw59vcmX/SdrV5AnvwHzTLutAiotqAXjgyqJPBnwyhp3CUOkaltLlUriao2UQ/JISBym" ..
    "ciWePFQ3Habm3V2X9piYz+PrONployVNTju7LJwzeOxWclvuqcPpfTCorXVuDh3gi+BvfWF2aUXdUYgR4a/pqW0tCThM+O64T/z4CRC/QuQL7RPNDn/ReOpJ" ..
    "hE85CrkKyRmAK8Z9oQIqlVLGvBgAUnP200G0TK+8i8c7DBlH2RmNB3qyGfR2YugoOSdE0TXrx9LmgvmCtdLYEvlET41JXiqd3lDmAkAF4dIsofcxdUO9ELSx" ..
    "H4FSeW8OE6ODD1NIjgfUdNJtWxIlSJqf+Quva1Zae9o9aHDoWhRjU0Ebdkb52P3sZd3E5lh0lYTD3Ri868u0KPGoa76AQmmHtCKhns1m0vWnwq1NgZJa/Z9s" ..
    "O+FgobdtqdKaec8WpdGVUrjt1ViCxKU4Lns9XtsaUREQN49NLlmX2A16PdceipiBA93oMhRPmEtuJk9t1KmDnYvTq6XHXcj6X5fZhFshayAr6XONwT7K7BhL" ..
    "c6MIzd3uLb2u53KApg93Mt+QgdIlbjyZiGW4jDE9RsjtqSzR3dBTekEIOdr4FiUVCzLq2ZGcO0sluH6VqHyXpsKxcbWYStk9atwWp6Fm96gbGHubyornKdpl" ..
    "oqrQwC8qJfaWfEUkDatrQW7YTGytdEhC2dzLE7FlhVzENIdctbT9tqQKz6APCOMzDEh8d/4lRZmQ65HimqLAYEcdOcfBUcDPJD/U/rg9R4cw69yWow7yOUIK" ..
    "Ymmer8Dq9xuyaAaTsCvd/kHKzoCI/TZHo9LZ5q4Qmt73L2DNWkLGrxCmZl964Wthv0PitXjoOvs9nfNf8TUHH0IY/UMdUw/9eAFs9vhDUrxR2O53yrvDNjUD" ..
    "HlcpRnEvu1V64zNlRSET/IEXQoq46IYEzGxKKY0WuhBb61PWVJ/Xo+ePznBFgijYKeeEn2XeEmFyVawMI/oqmz+C+7H2xuWdU/bERmIbrDib8s0FKKG1ss53" ..
    "B6Bih9IQ0JNDvojxzP0y6hO+EHV58/Vlx6SDV4ihh6LZMpTDjScNYTWgeBWBCmspfY0NfRy+2QqsQH/FyJbnIEqRDlHyFMal2ZSaQJfyUb1Wl0DQg10xjgUK" ..
    "It2Bm7jIQKShD5h3JMZfRgz8SFY4unDUfQsICuaRoTJQShmgxmjS4K3cHNCFhWoAUoex9WdI2b/AuSNM22V/IKaeBE5Ga/c7Z7e4sZYEgZeegIQENFY0/E23" ..
    "pmTgvf2nsLgTCtkHUPv4KwzXKofrDrxxVcmyW7eAYT8IiNcOarQw4J4W5eeaG4F60maznQyTeQBs9L3/so5GdV3in74tbL7Oor4BHFHw1yXzbsuoKDTFqcdp" ..
    "x1kBIN37GWJQx06+xSmzVMn0d/KyFyTE4E+s0KwzXT0Tfph+70ILtRP7FPDE1yRovs9EoxTPADHfA7UaIhEz8qlJNtKCGgVazj/YnaTaccB4IaU/jpmZI4cG" ..
    "F/DPtfU/LsdU2kL+cFM7XC4sYe/NUb76lrOddCUGhRHtl4c3d9nHc5yzkZDH84dduTjBDXsckCSsWiqk09XXAZZoSvGc6pl7hezlh2WqDbDWGL/jFeTnqSm/" ..
    "UF5mlUb1r8pgtkFVgtDUtUf/vUjHkxGDal6keJqXoVoEv/kyrTKscaEKSCZe330mDmGRxWdYfPY61KQ2KBnwrwpyebLXTumQorWfinODaVM6XGHwjwkUqVWn" ..
    "u/4YkxUhrI5/fvD5mnfNO2YGO0dNIG7RkCN+W5dtrqAUqrjNv0of/fVoKtrdnkPXRAJGi7c4xPsE/fPitYl/LRqmW1bCCvJuG3iqab2AuR1MB8NR1+s4QLWj" ..
    "HR9D8xoNaTPZFLyq9zAfdFoMoli01O2WCED6jgHtAcN/um5S5qpn2o0xHxwX+cQ42EKyVgtJRduQkixwfBwo/GA7r2FXraZAV6f6K8YSQEZNS1OFDzwdhGEm" ..
    "V8U0Wtjg3TnOFjnkclYrUk19AJxKo7otsnb6E4sNlr7R7AD0f32FFSnCmbB/fNFymsFIlJkJR+E7qsMncYxj9JdXFJgXbISCdv082m2xQ2wtnQ5j85K4RxAR" ..
    "4YWoP+Va1kYZ8oAL4nLzEh9TxSg1bmO9UYSZo0S1qZvq99rE5y7JustS0OrcN1seDbeI94gUUKxK92V9r6HfXBrNlaT5gRvG5dDYnFtn6ceIqNhvVL2BVaQg" ..
    "WhAFbAwf+d1U40cib0lmY7r7icSwOWCcB4cq6KcDf+KdfJYUjVvueuCFyticAQVl85fUWBDF3bApnG2EuKhlzxyqEmQujYYd6NbC4iExpqL9l6qvUNAezWDQ" ..
    "B1uaMhmO+g7KuptvlwpC00pAOx+pc3zv+9jNN4Jjcp6EUVLSS3DF4+A7kCA4wn/FZKp8pp33/ZeZV6QGf4xm7nGxLJfYY40WOVMDpWvbsF9GSaTgwGzj4mTH" ..
    "2U72eU8Zx4rh+bkI+C8olySkhNCxH2gemcFFcJE/XvddKGdtTdafFmkRcmmAF+5pdobNXo9+wrDTDFDFY6U6krtcUEEPPOEmG7XNlUbNKjBRaGGhJiddloPz" ..
    "hFEcAbSMHQXNl+WHfFQb5SkbLsyP9Pg19c+yTu4Grprd4xcGxG2fV9k821t8MUz2rNBtYTafpnJROsljzH//ZDW9L03JQ/dd+SKTO3sQ5cUxLD2CvzSuureW" ..
    "BQEqvDFEzr12FGe0rw1nIXpPsvtxAUIx5eAkLdzW4sac42KahURAIxjUArgWD3159CwQUTiFJO+yFycA8dit2UFjkuUc97j7JdTztyyYJHVT0GjAtC+aRyO0" ..
    "7s77QdUq6BbVYXvbuoUqiLfzPbBCI9cjFKFbt/gT7ha5X5rkJ0k+nqfEImLByrH7l5uGvEp6uvtbgmND7qpbJis3YUjSmW2iIYp1we6sfQGajEkcFkah8ysN" ..
    "dvE8sPEiRE7USyrBKAKhzs1o3xCa0qkDm2dansbCdNslrkgeqAW1hDShptXy0s7XXvLun8JYWdic1HvRsHCx9C+qbRaabS7U8UoTghwRsQ7zcPV45LdiZZ3J" ..
    "LyUuB2Av9LkJHBbOs1xAgkTQLuwRREG78BYEOpcZEW1uJNJiVmqjvNJrSSo857uBFp1N8T2fDU0cHGthHkxAIrxoP14/i73bPZBl21OxLIMzTlFPJHsik6IT" ..
    "uRoxsv+sGB3ZfVnzxAiysiSw9e9BlE1PDJh5W6a6w1Zw70evyBMhPOoLSOTFelnWV7w8Jz6wy2Efamf0gevQZ+b+FD1qonv9QhBcN9huA0+zz+j9h603+2ui" ..
    "qnqJmQ9/G1Fa3mVvQxO8gmrwz32JzoM2GLcg0bBvmI3Yl9/e7UzwgNd078YDm7LytUEtHCn1Us7Cst5bZj8RmUb6JnSG9ado/Ub8r5rn90Bb8Nb1HqJ1XCp6" ..
    "PgYzIx3Scm9bh+wULsKWmgHHEHHSU3Aed0AmBePgqH17/mN+4Y4P7ngJvJP9gMlrGuzkFCd8PpCdq4l0yjnGDFyLP2ARIh5FIiw1R60ynBUzKKQ3CWpD3/HS" ..
    "bLW5ExxuD0o8Ay17I2NZfcXpfQ96h97+AsBURz4I2Ebi1oXGPmMsHx3tTf7304DSJguAMdQp4AhIJR2nhQLEYzEJPgZsdaar9RDmkpGEIcVLjilMAJ/TpdqM" ..
    "xb0RV0MX6HsAEjFEEGizWTWrtmereTN2U2HHEpcNbu+TU72kRlfn9No1vDok/e78EHe6vLqMwsX67xImLCJUP8cw4drR0gVdkY20U/68X9rBlSLpAndVjcb1" ..
    "Z9+TNNbqOJld0w/UYT+x/H4w8yP5e1Z6QVjZu+2EIAd2OoC1pcLyMykQdNitYuuZazfWy36CG4ZEteN2qCPlucECdqiLh9DlBMB3788SO0PT71Rf5UNLVfP6" ..
    "JcUy/dHLFZY9+L9z1V2hFfqtVITdTtQ61zTgOCUdlLBrDossqjtIyFC+YHq0vh8DqmiuLNByDBqKLhGJebYaGSPi6PNW3UZNm2Yz5hu/THWD1NFje9ei1wKT" ..
    "mD63e1kDIdCXDruRV8Lk7hPKMfuG2qdOs/hJFv7L/9fNX16R/lYeaowNELDHJA5j808AEwGa1LL9unPYQl33nNRmn1eIwVfg7bx1QCjV9jwtKbH8r3MrZR/n" ..
    "h0SC44I4LOr2ZH1HhRHfFlmDejws0Fvl39gy8YYpjy6DPfmD8Kze+G+j3dqNFRNrhuznT3q9Dzzu/dfZuchMHCs+pHP7vsma0VcWUeucoo4HXz2r2GhbewSl" ..
    "tfdmxeWSPDhpOf7nfFOHLVXtJ4EwkzZNeYXIIRIJ+I4Z35s28JGdC1xbx8kq04gZErjtfautKSHuIU73p305RxWcWulziVHU3OhznrCu4kadYBQHGPbB1dst" ..
    "zkyVk0d8cxsA5LiLymisbrYAODCfpxYyYVzSSIdgzlTE1u29tFg6b5DtT9CMfM2PWx4xk8vNC0l8vOD2EcJJas/FomS9wA1B07dslV0v3agbwtT7hWvYZtAi" ..
    "eCkIkBdd37Q2bmxBDh31h+rEwWV+9zsdp6XdiIoZgCVx1cx2a9QSakdVyKCsV5+TBJG6qQZqgxBxnF1PncXR94SmTpTzPpINUrT2k1pPLp0YOQpVDfwJR0Xj" ..
    "Z3qmB6tAi3RbqQ8X+2xTTvAgWKY7+4030txe9wFSdSr+NR+GhzskDOxhpFbhzQeUAvi4FBznFvE/D8ScK3SWNFn9kfn/wLiCV3D1AY76RVDZetKsxmFICDJX" ..
    "7zaKwPQpW6lwOtvRjnoqXA1teoWBrUPxcAl1c+IHVAHJg4lsRNZJ4nIJXF1/omKUjyF8GHoj4PAVRwmskUrfKe6ULYR0iQH+ncoTYLQH8GzT6XHyEfWzyn/b" ..
    "gsgJZb/LQDWv9IcqScclz2tZNFvMzQuW6hQNiW4DV8EUUhyTVjxaWHJnvummHlmHVrP5ySRB/fBME+tPRwd8JKYG3/efJuhlcZaXkL+U6ScLHWdu2w2KOxD+" ..
    "OtRSSy/A0huGfv4UeCJCqaxDlya7yPGKcapaCxvoQSduZPgaialvKL6bdlpLk9av6Fl7hnjKP4qt8QeM7YAjI0yiPBrmrc2+vwgIRx6PzDF1s19jeJP/YwbQ" ..
    "BLJwBlPSY6C/IjGRMF8JZy8Juz5yFMS9Y+OJTXDvI3yOy2tkBF0R7R5Fu1rh/7Kot3WI2IwyDTakv9f4l5h4Y6566n/J+NzM5MIxPonJFaj7N3erC55TFmQg" ..
    "Co8oYnFLvDT1mkE4WZuGGybgv2ZfE/Ftz2A/1tr/hO9ZrcxfgU0e+qj2V9bRtNXR/vXe+qsUa6WGGbjgQVubmdrXFPNZLxiVD/N5dFD3H9dB6DoOiqiYfplA" ..
    "9Xth0PZIvGMroitXGyQk5uXYLM649agxxIoALbJlM7LbiNnAFVFmhITgZTqtzYRZAnxvji6H+LE7ad4J13XqYRBjtChx0yS6SgY3mU50h6u7Lrf7YnH6Zjan" ..
    "KgBr3feFQ2SCnha5L1lWZUUOxR67lGKZ6hJ1gIT6q8Pb2YjzFjXH653NNUBSnSWgZNsXIxT7gS0tpR8f2msfzmG/W6c+n1Wgj6DErnAdaummETMAI2r4CgBN" ..
    "7wn7zbQ371spC3OwRSCNpYYTfMk7Dp5OaK98xHa28MQNbHKr1pXqbZlX1iKWYlyP9CbpRAv27uzwet3RmoLGILbvISutQVsZ77sXQ/GOsKBS+O2TDHZECdEl" ..
    "jQxS9mMPUGn3yqoDO90/+8rQY9qkJEShup4MkMHuIHQPMBIONXSk0ZQl1V2kwAqp9EJKo8FQNzFqB7ZmrUSrFy8hz0M+QGFvc+1wpfwefkxS1Vj5wPijMY8D" ..
    "gcpI3jglx7EpNcBbc5tVrm6rdqum0HqFU+dRo/UfG1k1++t2BrMLKH9ngjsOcl3+bvHH3ilcvwtrG/+iZwNHxro1vSckSfCJQitCH5y06VImOl7IYM4n7Kud" ..
    "IQ+i/FAd4n6Qr9E5lHQl2IrcUVMwJGYd0ngylLR6fE5UZy27ZC1KAHKDIHHJ57ZdvoI8bwG6ouRRF0A4E+Ci6q8UtoWyQ1Hc5ZN0rITIRLKqBpKitcNAI0vW" ..
    "/IusPoEgkDUgobzZQpAMbb6S1K4j7sAD2IgDEm3fhDszA0zZnNGv/a+j09f7lOnNnXW9lW+rUdVKkFe5r4hcGjhh6okM3QQ5vzE7U9d8hRdIn8m/gohgfbHL" ..
    "s2GvuLpFztm3/hgy/s9imCPpdkL0sDBm2e/06+NcIGTA3IB1oV0KoX02pPYyEyg8ydcZEF4jxh26Y9qf5iUBQvsf3/+warud27o/GieGE89g4COToR956KTU" ..
    "F88v1TV5pI4qCFsc03DSAkeNtx3phvO6Yw3Kb8sY955vEC05hjkEEWK8aWiSjZjfjix0YLBs+J0RiDHIwo0IcGalUgNj+r28CPD60ROsnKf956ABC7O1OGHZ" ..
    "EeemqZktU9vwmCjvtcy8v86LE8Ow7aZzkSrNywQ7qiruT9/GZZJJvcD9gand56/XmUfbWEzppfyOLcBppYvhD2fFOulSVi7BUSXBeTZ1Ovki993ulaLl284d" ..
    "bwBUi0umuN9wcG/JSedmpE7nlWEVQqDn+s3jCF+9EiELoCOLVXlyac3dMWePspJYXbcY6iUClWKc6upCipQB5y494azuJg9qyeS3YHn3Z7im7pmxi10SvmVl" ..
    "2AfD5GyMcUvXTzokhBoFKf8/o/3o/ebCZvWxOzuwwqgRc08TwFJ2jBHEQdkMRQm2SNumvBMKaXSHow6ogIkwoBtGdV2V22oEI+z+qRUT9ldGOhIHewbGNt8I" ..
    "l8k6Iu4nhMLJbjBYVj+W4taezHotYbmcn2U6bALBdSyVAWJvMb48va/J2NWJzGKB/l5IEvCNoEhA9TetNm3p9enFnq7wIZ/ugmxOPJBq9F8hKBvyAAITpjeD" ..
    "GsoqAIKyszfAAEN0WF+fQCy6eDN0r79qtG9eO3kGG2EDNm5FxvLyyi6A/wBIZ3gWR6g9WQO4CisyDmywqugAHGBXmx68YetCFi8G2jvriVY6APigXEHq90d8" ..
    "f+Mwr1jlfgDr//pPY2dJHopChkqpYQwdndaq9iIKGXLS67AzXMbDkcRVeKR0VSJdGo58X9AFCGiKqH1Bpz488zVnX0wrrEHhxg/hGgroW12r0hJEd6Bx6sKS" ..
    "s2duzAp5PyUJ7ho6k5uP7USyhtV50MKK9S0avZ+UevFoDiZCfg7riZVnhyhiZdWSr8Poi9jZJrXrXDqFVHKjmnpmf72UioJY3X7UqGIpmBl1mRLYyFzOd8Q7" ..
    "jRCkD75A8t8RgEF3+8g5Du8McLtItqUWnYwCLH+gf8UlQLpErBeunGiOdHu8RDlx6bw9AmjAIAenNeWDy5UNkBIuA4TXwVeOHbBy/qbciwaUKBSj4IUSBr9y" ..
    "qlxoIwOdLR/my1bQIjkuOE32fqQ9ET/ofm3pP0/hZK/C/UOv91+sYqGZL1RUUy6vV6+pNuKBYlYB9kfg3Wa3RQGCHn4GxJokdE+GF66itrhNnMk+QYqrnfd1" ..
    "kK7dsk/50BeFLumQNqtEdTqJ8ujYP9u6NPeja1imEp5rh+O8v2j7hBXJClw9ydtmZQ701CWCql6Yg0cBefCENfsZ2QVMfhc91KoCypOHlNgAOaAuSIyvqPjY" ..
    "SHa/nO4fpiAjAnmrNJNrKuezGncHRdnSjDHtnqW7brMGeM1TEAjNwwiX1T/cNabCTW8DC5FjoJfimQ4BjaHCTK7TxK+qFCbST8GmC/VGmMHiB8BU8nJ8dNAI" ..
    "zdvQ8J6yAf0dUROeJq/BTgQw50+hfzaR3oAcL+M1/ry+IPG/E8XwvHoAJDCGhMD8N+Y38y48AQLQDndJP0UEHrgAcFAGraWaWUPv+NpFggT0e6pp/eiwJlY9" ..
    "dpCqgd+qfbUSbQWO99Lyp9r105FuWGnh2bu4GeHOuoADx3wHQC/30vctO+fc8EoRlVxorfUTi3D27whn2aRmjzWzZmZw7cRfHBGKBRxzJdu8oF2mtULO3Elx" ..
    "nPfjd65BpAABfGb8ZiI3mUmuEEOjqovE2snfQ5oV4dViUY7KAGMxYp+aiYIzLPhxu0NxGIJcgoamaSVG23cuvuXJ5XXEA/+1z0eJED5sTijNatt0H9WDtbwh" ..
    "azjI7Gs3JGTbM02hOctXrkdFDZYIte/FKsV75n5NEoWv155T+EomOPBajkeqfe1JcNqw+uCumogiF6345/fTug9j35ocfJ86Byw8PLFWuu72gaeMFS8I6tkD" ..
    "dyirtTgpGXdJUFtyFV9qClXRWUEVy4/eHpRDw1J6gryX82KH7PMTjnMjjoa0AdeRyNQXbVN7ItADnQ6kA87kAD46GvIRw9dGL3Wc88Gb7ULkH0SEB6Cr24sB" ..
    "C5FuMrIwoU7od6gCJiscZycpeNnl7cclumoamJTAYQ+cK70HzVLyM6nPMke8I4N2/B9Ma+KGOJmiKP4W2hqvlp+XJjvFFLJpCltPjVbRt9mHq0XD5dopw3af" ..
    "EnDr7gF3KlWiYGlCPPJLIdWDijIivrTR/kyjRQjGW15xs6LQq8gWJf+uP7j/mDAecAOOEaWK8ccU/gcFyLAGi25BGub5hceAgd+3/bOBfRNmrkAjuWE4cc+d" ..
    "BY5Vv8QL4otIwiTLt2EcC++3BFoB8qSTNHkSNvNpYeoUFFwM6KHoXFTTmaos+HXJ3SEqHIoiA8sTmZI5tCrQ7psoysdRHwatyYBqikRfPiywjZlE8Owl+/ND" ..
    "EkFE79V1dUYRbuR7ZfwnE2yuScxEVgFAEud0lD2WIbVK1HXTg6RnQaHl2HoVicUMIn7Rm+gCRKe4FH6DNAyi8d2wxlG0tqwIZ8rWUEN67pJ+QtgAI7E1pIpU" ..
    "wD75ggERFDlZuyMMvhCqf5qIi5pmkyJ5R5BbVLn2jwUiPIak9jgyQ+EB5R5RqYc0Uo97RZhmwl82hCCBBW99u4LIydCk/wEVFUDSnXKLrdzXZ7oIpyB3L5qD" ..
    "k28g8OGqdqnrb8Cdc1oHfe1jD/ET7O5PVQEYmsnHUaPXfRyg+w+e+LSN1yvKdGQ3KBMIAzOmYGvVeE9hWWaE0Ie8hHE1LLz71MUhYQdAr1njDW3zkgMb52VL" ..
    "ZBkC/2y1KxJzLIGAhbabPA57Xra1gbSExMKKwe6uERhK4JRYLRmnCRsj6Popm4TontfSrAUa46DdbZm3epA1kLFncJSp9Nkp2ZkXwDLR7fLNPOR2SyUdt46b" ..
    "1YMKv3RG8IJCeSbAXf3jDzxsKdcxjTXI7xOy38FG5qqH28Zm5MVTfZ/leqRf9Pkan4vqyKOUxkAm/25dJ6IVU0pQyWuUQ8OzzeLe62LLnRje57SVNdMMyctn" ..
    "rxtjiTHZRs4G3CBYD99axT62OhW1VPZjx9FXfbuGpHo60gpz1N4xKUVs2KxJ7ZmXu15Nyu9R3id4LfWPiB1gvUwuwXUwg2yYzCii4r61VUWS5U6xVsBUdnS7" ..
    "7DC4l0puq15NEtyVdkQXauO7hphlMu8Tr63ukNBYiSXIDyMcL7dM+BAYXXpSeI0fYLMIHuYE/p04Ax0bYJQ+likE85KrVOTW6snRBj1rUPskdmL1HdZLg/lC" ..
    "t0AEQqr8wyIuAW2wTOTtVN55AAAAAAE7Jj50ABhOAkJSw8Mc+0PCOJ3i6+h+UuPj6CPC/3G7Gip6CKdjqkEuJbPO468T6+lRWO/H3eHhCVc0KTyRFf6uYxby" ..
    "xcECBsm/+6nztOz0SQJN05lf/JlwNvTBT3yKD4R1ewuc5sWakRTg3WiAPOXUzYtgmMAAAA=="
-- TIN HUD background image (embedded in this script; no Image ID needed).
local function tinDecode64(data)
    local chars="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local map={}
    for i=1,#chars do map[chars:sub(i,i)]=i-1 end
    data=data:gsub("[^A-Za-z0-9+/=]","")
    local out={}
    for i=1,#data,4 do
        local a=map[data:sub(i,i)] or 0
        local b=map[data:sub(i+1,i+1)] or 0
        local c=map[data:sub(i+2,i+2)] or 0
        local d=map[data:sub(i+3,i+3)] or 0
        local n=a*262144+b*4096+c*64+d
        out[#out+1]=string.char(math.floor(n/65536)%256)
        if data:sub(i+2,i+2)~="=" then out[#out+1]=string.char(math.floor(n/256)%256) end
        if data:sub(i+3,i+3)~="=" then out[#out+1]=string.char(n%256) end
    end
    return table.concat(out)
end
local tinImageAsset
pcall(function()
    if type(writefile)=="function" and type(getcustomasset)=="function" then
        local path="Tín_HUD_Background.png"
        if type(isfile)~="function" or not isfile(path) then
            writefile(path,tinDecode64(TIN_IMAGE_B64))
        end
        tinImageAsset=getcustomasset(path)
    end
end)

local shell=Instance.new("Frame")
shell.Name="TinHudDock"
shell.Size=UDim2.fromOffset(300,300)
shell.AnchorPoint=Vector2.new(1,0)
shell.Position=UDim2.new(1,-14,0.34,0)
shell.BackgroundColor3=dark
shell.BackgroundTransparency=0.08
shell.BorderSizePixel=0
shell.ZIndex=20
shell.Parent=gui
round(shell,19)
gradient(shell,rgb(20,12,40),rgb(7,5,18),90)
local rim=edge(shell,rgb(190,75,255),1.6,.08)

local heroImage=Instance.new("ImageLabel")
heroImage.Name="TinHudFullArtwork"
heroImage.BackgroundTransparency=1
heroImage.Size=UDim2.fromScale(1,1)
heroImage.Position=UDim2.fromScale(0,0)
heroImage.ScaleType=Enum.ScaleType.Fit
heroImage.ImageTransparency=0.12
heroImage.ZIndex=20
heroImage.Parent=shell
if tinImageAsset then
    heroImage.Image=tinImageAsset
else
    heroImage.Image=""
    warn("TÍN HUD: Executor cần hỗ trợ writefile và getcustomasset để hiển thị ảnh nền nhúng.")
end
round(heroImage,19)

local shade=Instance.new("Frame")
shade.Name="ArtworkShade"
shade.Size=UDim2.fromScale(1,1)
shade.BackgroundColor3=rgb(8,3,18)
shade.BackgroundTransparency=0.40
shade.BorderSizePixel=0
shade.ZIndex=21
shade.Parent=shell
round(shade,19)

local accent=Instance.new("Frame")
accent.Name="Accent"
accent.Size=UDim2.new(1,-18,0,2)
accent.Position=UDim2.fromOffset(9,0)
accent.BackgroundColor3=cyan
accent.BorderSizePixel=0
accent.ZIndex=22
accent.Parent=shell
round(accent,2)
gradient(accent,blue,cyan,0)

local logo=Instance.new("Frame")
logo.Name="Logo"
logo.Size=UDim2.fromOffset(48,48)
logo.Position=UDim2.fromOffset(12,12)
logo.BackgroundColor3=blue
logo.BorderSizePixel=0
logo.ZIndex=23
logo.Parent=shell
round(logo,12)
gradient(logo,rgb(72,218,255),rgb(32,115,220),45)

local logoText=Instance.new("TextLabel")
logoText.BackgroundTransparency=1
logoText.Size=UDim2.fromScale(1,1)
logoText.Text="T"
logoText.Font=Enum.Font.GothamBlack
logoText.TextSize=22
logoText.TextColor3=white
logoText.ZIndex=24
logoText.Parent=logo

local title=Instance.new("TextLabel")
title.Name="Title"
title.BackgroundTransparency=1
title.Position=UDim2.fromOffset(70,13)
title.Size=UDim2.fromOffset(145,25)
title.Text="TÍN HUD"
title.Font=Enum.Font.GothamBlack
title.TextSize=18
title.TextColor3=white
title.TextXAlignment=Enum.TextXAlignment.Left
title.ZIndex=23
title.Parent=shell

local subtitle=Instance.new("TextLabel")
subtitle.Name="Subtitle"
subtitle.BackgroundTransparency=1
subtitle.Position=UDim2.fromOffset(70,40)
subtitle.Size=UDim2.fromOffset(190,18)
subtitle.Text="TIN TRỌNG  •  BLOX FRUITS"
subtitle.Font=Enum.Font.GothamMedium
subtitle.TextSize=10
subtitle.TextColor3=muted
subtitle.TextXAlignment=Enum.TextXAlignment.Left
subtitle.ZIndex=23
subtitle.Parent=shell

local function makeLanguageButton(text,x,isActive)
    local b=Instance.new("TextButton")
    b.Name=text.."Button"
    b.Size=UDim2.fromOffset(34,30)
    b.Position=UDim2.fromOffset(x+190,255)
    b.BackgroundColor3=isActive and blue or rgb(23,39,56)
    b.BorderSizePixel=0
    b.Text=text
    b.Font=Enum.Font.GothamBold
    b.TextSize=11
    b.TextColor3=isActive and dark or muted
    b.AutoButtonColor=false
    b.ZIndex=24
    b.Parent=shell
    round(b,9)
    edge(b,isActive and cyan or rgb(48,72,94),1,.35)
    return b
end

local vi=makeLanguageButton("VI",0,true)
local en=makeLanguageButton("EN",39,false)

local input=game:GetService("UserInputService")
local pointer,origin,startPosition,dragged
local function beginDrag(i)
    if pointer then return end
    if i.UserInputType~=Enum.UserInputType.Touch and i.UserInputType~=Enum.UserInputType.MouseButton1 then return end
    pointer=i
    origin=i.Position
    startPosition=shell.Position
    dragged=false
end

shell.InputBegan:Connect(beginDrag)
input.InputChanged:Connect(function(i)
    if not pointer then return end
    if i~=pointer and not (pointer.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement) then return end
    local delta=i.Position-origin
    if not dragged and delta.Magnitude<6 then return end
    dragged=true
    shell.Position=UDim2.new(
        startPosition.X.Scale,startPosition.X.Offset+delta.X,
        startPosition.Y.Scale,startPosition.Y.Offset+delta.Y
    )
end)
input.InputEnded:Connect(function(i)
    if i==pointer then
        task.delay(.05,function() pointer=nil end)
    end
end)

local motion=0
local function selectLanguage(value)
    if not active or dragged or value==vietnamese then return end
    vietnamese=value
    motion=motion+1
    animate(vi,.16,{
        BackgroundColor3=value and blue or rgb(23,39,56),
        TextColor3=value and dark or muted
    })
    animate(en,.16,{
        BackgroundColor3=(not value) and rgb(245,190,72) or rgb(23,39,56),
        TextColor3=(not value) and rgb(25,20,9) or muted
    })
    rim.Color=value and blue or rgb(245,190,72)
    accent.BackgroundColor3=value and cyan or rgb(245,190,72)
    for _,r in pairs(tracked) do
        if vietnamese or r.shown~=r.original then enqueue(r) end
    end
end

connect(vi.Activated,function() selectLanguage(true) end)
connect(en.Activated,function() selectLanguage(false) end)

for _,root in ipairs(roots) do
    pcall(function()
        connect(root.DescendantAdded,observe)
        if root:IsA("ScreenGui") then schedule(root) end
        task.defer(function()
            if not active then return end
            for _,o in ipairs(root:GetDescendants()) do if o:IsA("ScreenGui") then schedule(o) end end
        end)
    end)
end
env[CLEANUP]=function()
    if not active then return end
    active=false; cancelAnimations()
    table.clear(queue)
    for _,c in ipairs(connections) do c:Disconnect() end
    for o,r in pairs(tracked) do
        if r.connection then r.connection:Disconnect() end
        pcall(function() if o.Parent and o[r.key]~=r.original then o[r.key]=r.original end end)
    end
    table.clear(tracked); gui:Destroy(); env[CLEANUP]=nil
end

-- Remote code is controlled by its provider.
local success,err=pcall(function()
    while active and fetched==nil do task.wait() end
    if not active then return end
    if not fetched then error(source) end

    local launch,reason=loadstring(source)
    source=nil
    if not launch then error(reason) end
    launch()
end)
if not success and active then
    warn("TÍN HUD: "..tostring(err))
end
