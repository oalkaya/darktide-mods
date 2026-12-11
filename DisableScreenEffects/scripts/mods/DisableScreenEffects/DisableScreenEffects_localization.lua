local mod = get_mod("DisableScreenEffects")
local MoodSettings = require("scripts/settings/camera/mood/mood_settings")
local mood_types = MoodSettings.mood_types

local BuffTemplates = require("scripts/settings/buff/buff_templates")

mod.screenspace_effects = {
	"corruptor_ambience",
	"content/fx/particles/screenspace/screen_stunned_light",
	"content/fx/particles/screenspace/screen_stunned_heavy",
	"content/fx/particles/screenspace/screen_blood_splatter",
}

-- 精确对照表：键就是游戏里的 buff / mood 内部名，值是对应的完整中文。
-- 从这里查得到的直接显示中文，查不到的才退回下面的词表拼接。
-- 想补条目直接往这张表里加一行即可。
-- 译名对齐游戏内叫法：职业=灵能者/狂信徒/老兵/欧格林/护教军/巢都渣滓/法务官/修女，
-- 战斗技能、基石、韧性、腐化、危机值、撕裂、眩晕 均取游戏内用词。
local zh_exact = {
	-- 法务官（Arbites / adamant）
	["adamant_combat_ability_charge"] = "法务官·战斗技能充能",
	["adamant_drone_base_buff"] = "法务官·獒犬基础增益",
	["adamant_drone_improved_buff"] = "法务官·獒犬强化增益",
	["adamant_forceful_active_effect"] = "法务官·强力效果",
	["adamant_hunt_stance"] = "法务官·狩猎姿态",
	["adamant_post_charge_buff"] = "法务官·冲锋后增益",

	-- 纳垢与混沌
	["beast_of_nurgle_in_slime"] = "纳垢巨兽·陷入黏液",
	["blessed_by_the_garden"] = "花园赐福",
	["chaos_beast_of_nurgle_being_eaten"] = "纳垢巨兽·被吞噬",
	["chaos_beast_of_nurgle_hit_by_vomit"] = "纳垢巨兽·被呕吐物命中",
	["chaos_daemonhost_ambience"] = "恶魔宿主环境氛围",
	["cm_habs_tree_in_slime"] = "黏液中的哈布斯树",
	["expedition_nurgle_flies"] = "远征·纳垢蝇群",
	["expeditions_death_imminent"] = "远征·死亡临近",
	["grudge_mark_rotflies_aura_debuff"] = "怨念标记·腐蝇光环减益",
	["spillway_nurgle_transition"] = "泄洪道·纳垢转场",
	["spillway_wizard_warp_lightning"] = "泄洪道·巫师亚空间闪电",

	-- 巢都渣滓（Hive Scum / broker）
	["broker_combat_ability_focus"] = "巢都渣滓·战斗技能专注",
	["broker_combat_ability_punk_rage"] = "巢都渣滓·战斗技能狂怒",
	["broker_punk_rage_exhaustion"] = "巢都渣滓·狂怒力竭",
	["broker_punk_rage_stance"] = "巢都渣滓·狂怒姿态",

	-- 护教军（Skitarii / cryptic）
	["cryptic_discharge_weapon_shock_effect"] = "护教军·武器放电效果",
	["cryptic_grenade_ability_force_field"] = "护教军·手雷力场",
	["cryptic_precision_stance_one_charge"] = "护教军·精准姿态（一层充能）",
	["cryptic_precision_stance_two_charges"] = "护教军·精准姿态（两层充能）",
	["cryptic_precision_stance_three_charges"] = "护教军·精准姿态（三层充能）",

	-- 修女见习者（Dauntless / Sister Novitiate）
	["dauntless_ally_hit_by_whip"] = "修女·队友被鞭击命中",
	["dauntless_banner_buff"] = "修女·圣像增益",
	["dauntless_keystone_auto_chastise_screenspace"] = "修女·基石自动惩戒",
	["dauntless_passive_resist_death_effect"] = "修女·被动免死效果",
	["dauntless_prayer"] = "修女·祷言",

	-- 腐化与毒气
	["corruption"] = "腐化",
	["corruption_taken"] = "承受腐化",
	["corruptor_ambience"] = "腐化者环境氛围",
	["corruptor_proximity"] = "腐化者临近",
	["in_buildup_twin_toxic_gas"] = "双重毒气·累积中",
	["in_cultist_grenadier_gas"] = "邪教徒掷弹兵毒气中",
	["in_toxic_gas"] = "毒气中",
	["in_twin_toxic_gas"] = "双重毒气中",
	["left_toxic_gas"] = "离开毒气",

	-- 生命、韧性与压制
	["critical_health"] = "濒危生命",
	["damage_taken"] = "承受伤害",
	["hit_by_poxburster_bile"] = "被疫爆者胆汁命中",
	["knocked_down"] = "被击倒",
	["last_wound"] = "最后生命格",
	["netted_damage_tick"] = "被网困·持续伤害",
	["no_toughness"] = "无韧性",
	["suppression_high"] = "高强度压制",
	["suppression_low"] = "低强度压制",
	["suppression_ongoing"] = "持续压制",
	["toughness_absorbed"] = "韧性吸收",
	["toughness_absorbed_melee"] = "韧性吸收·近战",
	["toughness_broken"] = "韧性破碎",
	["warped_critical"] = "亚空间扭曲·暴击",
	["warped_low_to_high"] = "亚空间扭曲·由弱转强",

	-- 敌人技能特效
	["houndmaster_electrocution"] = "猎犬大师·电击",
	["poxwalker_spewer_in_vomit"] = "疫行者喷吐者·呕吐物中",
	["poxwalker_spewer_puked_on"] = "疫行者喷吐者·被呕吐命中",

	-- 欧格林
	["ogryn_combat_ability_charge"] = "欧格林·战斗技能冲锋",
	["ogryn_combat_ability_shout"] = "欧格林·战斗技能怒吼",
	["ogryn_combat_ability_stance"] = "欧格林·战斗技能姿态",

	-- 灵能者
	["psyker_combat_ability_shout"] = "灵能者·战斗技能尖啸",
	["psyker_efficient_smites"] = "灵能者·高效制裁",
	["psyker_empowered_grenades_passive_visual_buff"] = "灵能者·强化手雷被动",
	["psyker_empowered_grenades_passive_visual_buff_increased"] = "灵能者·强化手雷被动（强化）",
	["psyker_force_field_buff"] = "灵能者·力场增益",
	["psyker_overcharge_stance"] = "灵能者·过载姿态",
	["psyker_overcharge_stance_damage"] = "灵能者·过载姿态伤害",
	["psyker_overcharge_stance_finesse_damage"] = "灵能者·过载姿态精准伤害",

	-- 老兵
	["veteran_allies_kills_damage_buff"] = "老兵·队友击杀伤害增益",
	["veteran_combat_ability_stance"] = "老兵·战斗技能姿态",
	["veteran_combat_ability_stance_master"] = "老兵·战斗技能姿态精通",
	["veteran_combat_ability_stance_master_increased_duration"] = "老兵·战斗技能姿态精通（延长持续时间）",
	["veteran_improved_tag_effect"] = "老兵·强化标记效果",
	["veteran_invisibility"] = "老兵·隐身",
	["veteran_snipers_focus_effect"] = "老兵·狙击专注效果",
	["veteran_stealth"] = "老兵·潜行",
	["veteran_stealth_and_stance"] = "老兵·潜行与姿态",

	-- 狂信徒
	["zealot_channel_toughness_damage_reduction"] = "狂信徒·引导韧性伤害减免",
	["zealot_combat_ability_dash"] = "狂信徒·战斗技能冲刺",
	["zealot_dash_buff"] = "狂信徒·冲刺增益",
	["zealot_fanatic_rage_buff"] = "狂信徒·狂热之怒增益",
	["zealot_fanatic_rage_major"] = "狂信徒·狂热之怒（强）",
	["zealot_fanatic_rage_minor"] = "狂信徒·狂热之怒（弱）",
	["zealot_fanatic_rage_shared"] = "狂信徒·狂热之怒（共享）",
	["zealot_invisibility"] = "狂信徒·隐身",
	["zealot_invisibility_increased_duration"] = "狂信徒·隐身（延长持续时间）",
	["zealot_preacher_ally_defensive_buff"] = "狂信徒·布道者队友防御增益",

	-- 通用状态与兴奋剂（游戏内道具叫「兴奋剂」，不叫注射器）
	["generic_stealth"] = "通用隐身",
	["live_event_saints_buff_revive"] = "活动·圣徒增益复活",
	["live_heal_test"] = "治疗测试",
	["stealth"] = "隐身",
	["story_echo"] = "剧情回响",
	["syringe_ability"] = "专注兴奋剂",
	["syringe_broker"] = "巢都渣滓·兴奋剂补给",
	["syringe_corruption"] = "医疗兴奋剂",
	["syringe_power"] = "战斗兴奋剂",
	["syringe_speed"] = "迅捷兴奋剂",
	["disable_plasmagun"] = "等离子枪过热",
}

-- 备用词表：精确表里查不到的新名称，用这里的词拼出中文。
-- 键可以是单词（damage）或词组（warp_charge），词组优先匹配，避免 charge 抢先吃掉 warp_charge。
-- 未收录的词原样保留，所以游戏新增内容时最多显示英文，不会报错。
local zh_terms = {
	-- 职业
	["psyker"] = "灵能者",
	["zealot"] = "狂信徒",
	["veteran"] = "老兵",
	["ogryn"] = "欧格林",
	["skitarii"] = "护教军",
	["cryptic"] = "护教军",
	["hive_scum"] = "巢都渣滓",
	["broker"] = "巢都渣滓",
	["sister"] = "修女",
	["arbites"] = "法务官",
	["adamant"] = "法务官",
	["dauntless"] = "修女",

	-- 资源与状态
	["health"] = "生命",
	["wound"] = "生命格",
	["wounds"] = "生命格",
	["toughness"] = "韧性",
	["stamina"] = "体力",
	["peril"] = "危机值",
	["warp_charge"] = "亚空间充能",
	["warp"] = "亚空间",
	["soulblaze"] = "灵魂烈焰",
	["corruption"] = "腐化",
	["ammo"] = "弹药",
	["grenade"] = "手雷",
	["grenades"] = "手雷",
	["syringe"] = "兴奋剂",
	["stimm"] = "兴奋剂",
	["stim"] = "兴奋剂",

	-- 数值修饰
	["modifier"] = "修正",
	["bonus"] = "加成",
	["buff"] = "增益",
	["debuff"] = "减益",
	["increase"] = "提升",
	["increased"] = "强化",
	["improved"] = "强化",
	["base"] = "基础",
	["major"] = "强",
	["minor"] = "弱",
	["reduction"] = "减免",
	["multiplier"] = "倍率",
	["regen"] = "回复",
	["regeneration"] = "回复",
	["revive"] = "复活",
	["resistance"] = "抗性",
	["resist"] = "抗性",
	["immunity"] = "免疫",
	["chance"] = "几率",
	["cost"] = "消耗",
	["duration"] = "持续时间",
	["cooldown"] = "冷却",
	["stack"] = "层数",
	["stacks"] = "层数",
	["charges"] = "充能",
	["charge"] = "充能",
	["max"] = "最大",
	["extra"] = "额外",
	["innate"] = "固有",
	["value"] = "数值",
	["threshold"] = "阈值",
	["tick"] = "伤害跳",

	-- 伤害与输出
	["damage"] = "伤害",
	["damage_reduction"] = "伤害减免",
	["damage_taken"] = "承受伤害",
	["damage_dealt"] = "造成伤害",
	["output"] = "输出",
	["melee"] = "近战",
	["ranged"] = "远程",
	["crit"] = "暴击",
	["critical"] = "暴击",
	["finesse"] = "精准",
	["weakspot"] = "弱点",
	["headshot"] = "爆头",
	["rending"] = "撕裂",
	["brittleness"] = "脆化",
	["armour"] = "护甲",
	["armor"] = "护甲",
	["penetration"] = "穿透",
	["cleave"] = "劈砍",
	["hit_mass"] = "命中质量",
	["impact"] = "冲击",
	["stagger"] = "硬直",
	["suppression"] = "压制",
	["knockback"] = "击退",
	["knockdown"] = "击倒",
	["explosion"] = "爆炸",
	["blast"] = "爆破",
	["dot"] = "持续伤害",
	["dps"] = "每秒伤害",

	-- 移动
	["sprint"] = "疾跑",
	["dash"] = "冲刺",
	["dodge"] = "闪避",
	["slide"] = "滑铲",
	["movement"] = "移动",
	["speed"] = "速度",
	["slow"] = "减速",
	["haste"] = "加速",
	["acceleration"] = "加速度",

	-- 防御
	["block"] = "格挡",
	["push"] = "推搡",
	["shield"] = "护盾",
	["force_field"] = "力场",
	["parry"] = "招架",
	["defensive"] = "防御",
	["banner"] = "圣像",

	-- 状态效果
	["bleed"] = "流血",
	["bleeding"] = "流血",
	["burn"] = "燃烧",
	["burning"] = "燃烧",
	["fire"] = "火焰",
	["warpfire"] = "亚空间火焰",
	["electrocution"] = "电击",
	["electrocute"] = "电击",
	["electrocuted"] = "电击",
	["discharge"] = "放电",
	["shock"] = "电击",
	["toxin"] = "毒素",
	["toxic"] = "毒",
	["poison"] = "毒素",
	["gas"] = "毒气",
	["slime"] = "黏液",
	["vomit"] = "呕吐物",
	["bile"] = "胆汁",
	["smoke"] = "烟雾",
	["flash"] = "闪光",
	["blind"] = "致盲",
	["deafen"] = "失聪",
	["stun"] = "眩晕",
	["stunned"] = "眩晕",
	["corrupted"] = "腐化",
	["warped"] = "亚空间扭曲",
	["stealth"] = "隐身",
	["invisibility"] = "隐身",
	["exhaustion"] = "力竭",
	["imminent"] = "临近",
	["broken"] = "破碎",
	["absorbed"] = "吸收",
	["near"] = "临近",
	["proximity"] = "临近",
	["being_eaten"] = "被吞噬",
	["eaten"] = "被吞噬",
	["hit_by"] = "被命中",
	["hit"] = "命中",
	["ongoing"] = "持续",

	-- 技能与天赋
	["ability"] = "技能",
	["combat_ability"] = "战斗技能",
	["talent"] = "天赋",
	["blitz"] = "副技能",
	["aura"] = "光环",
	["beacon"] = "信标",
	["keystone"] = "基石",
	["feat"] = "成就",
	["blessing"] = "祝福",
	["perk"] = "词条",
	["trait"] = "特性",
	["overcharge"] = "过载",
	["overheat"] = "过热",
	["active"] = "主动",
	["passive"] = "被动",
	["stance"] = "姿态",
	["prayer"] = "祷言",
	["rage"] = "狂怒",
	["fanatic"] = "狂热",
	["focus"] = "专注",
	["precision"] = "精准",
	["empowered"] = "强化",
	["smites"] = "制裁",
	["chastise"] = "惩戒",
	["tag"] = "标记",
	["mark"] = "标记",
	["master"] = "精通",

	-- 物品与资源
	["weapon"] = "武器",
	["magazine"] = "弹匣",
	["clip"] = "弹夹",
	["reload"] = "装填",
	["recoil"] = "后坐力",
	["spread"] = "散布",
	["pickup"] = "拾取",
	["loot"] = "战利品",
	["material"] = "材料",
	["plasteel"] = "塑钢",
	["diamantine"] = "金刚砂",
	["docket"] = "金币",
	["dockets"] = "金币",
	["marks"] = "印记",
	["currency"] = "货币",
	["xp"] = "经验",
	["experience"] = "经验",
	["level"] = "等级",
	["rank"] = "阶级",
	["curio"] = "护符",
	["gadget"] = "饰品",
	["medicae"] = "医疗",
	["med"] = "医疗",
	["crate"] = "箱子",
	["chest"] = "箱柜",
	["drone"] = "獒犬",

	-- 单位与阵营
	["enemy"] = "敌人",
	["enemies"] = "敌人",
	["team"] = "队伍",
	["crew"] = "小队",
	["ally"] = "队友",
	["allies"] = "队友",
	["self"] = "自身",
	["target"] = "目标",
	["boss"] = "首领",
	["monster"] = "巨兽",
	["horde"] = "虫群",
	["elite"] = "精英",
	["special"] = "特殊",
	["vanguard"] = "先锋",
	["daemonhost"] = "恶魔宿主",
	["daemon"] = "恶魔",
	["chaos"] = "混沌",
	["nurgle"] = "纳垢",
	["heretic"] = "异端",
	["houndmaster"] = "猎犬大师",
	["poxwalker"] = "疫行者",
	["spewer"] = "喷吐者",
	["poxburster"] = "疫爆者",
	["beast_of_nurgle"] = "纳垢巨兽",
	["saints"] = "圣徒",
	["preacher"] = "布道者",
	["wizard"] = "巫师",
	["cultist"] = "邪教徒",
	["grenadier"] = "掷弹兵",

	-- 场景与画面
	["default"] = "默认",
	["combat"] = "战斗",
	["mission"] = "任务",
	["havoc"] = "浩劫",
	["expedition"] = "远征",
	["expeditions"] = "远征",
	["spillway"] = "泄洪道",
	["screen"] = "屏幕",
	["screenspace"] = "屏幕空间",
	["ambience"] = "环境氛围",
	["particle"] = "粒子",
	["effect"] = "效果",
	["effects"] = "效果",
	["fx"] = "特效",
	["vfx"] = "视觉特效",
	["distortion"] = "扭曲",
	["blur"] = "模糊",
	["blood"] = "血液",
	["splatter"] = "飞溅",
	["low"] = "低",
	["high"] = "高",
	["one"] = "一层",
	["two"] = "两层",
	["three"] = "三层",
	["twin"] = "双重",
	["buildup"] = "累积",
	["garden"] = "花园",
	["flies"] = "蝇群",
	["rotflies"] = "腐蝇",
	["aura"] = "光环",
	["tree"] = "树",
	["transition"] = "转场",
	["whip"] = "鞭击",
	["lightning"] = "闪电",
	["live"] = "活动",
	["event"] = "活动",
	["story"] = "剧情",
	["echo"] = "回响",
	["heal"] = "治疗",
	["test"] = "测试",
	["netted"] = "被网困",
	["generic"] = "通用",
	["kills"] = "击杀",
	["snipers"] = "狙击",
	["post"] = "之后",
	["channel"] = "引导",
	["auto"] = "自动",
	["shared"] = "共享",
	["exequies"] = "远征",
	["cm"] = "CM",
	["habs"] = "哈布斯",
	["player"] = "玩家",
	["teammate"] = "队友",
	["coherency"] = "协同",
}

-- 按 "_" 切成词，再从左往右做最长优先匹配：
-- 先试多词组合（如 psyker_warp_charge 里的 warp_charge），不成再退到单词。
-- 这样不会出现 stun 吃掉 stunned 的子串误伤。
local function to_zh(name)
	local tokens = {}
	for token in name:gmatch("[^_]+") do
		tokens[#tokens + 1] = token
	end

	local out = {}
	local i = 1
	while i <= #tokens do
		local hit_len, hit_text = 0, nil
		for n = math.min(4, #tokens - i + 1), 1, -1 do
			local key = table.concat(tokens, "_", i, i + n - 1)
			if zh_terms[key] then
				hit_len, hit_text = n, zh_terms[key]
				break
			end
		end

		if hit_len > 0 then
			out[#out + 1] = hit_text
			i = i + hit_len
		else
			out[#out + 1] = tokens[i]
			i = i + 1
		end
	end

	return table.concat(out, "·")
end

-- 先查精确表，查不到再按词拼接。
local function zh_label(name)
	return zh_exact[name] or to_zh(name)
end

local function localize(name)
	return {
		en = string.format("Disable %s", (string.gsub(name, "_", " "))),
		["zh-cn"] = string.format("禁用 %s", zh_label(name)),
		ru = string.format("Отключение %s", (string.gsub(name, "_", " "))),
	}
end

local localization = {
	mod_name = {
		en = "Disable Screen Effects",
		["zh-cn"] = "禁用屏幕特效",
		ru = "Отключение экранных эффектов",
	},
	mod_description = {
		en = "Makes all screen effects toggleable",
		["zh-cn"] = "允许开关所有屏幕特效",
		ru = "Позволяет переключать видимость экранных эффектов",
	},
	disable_plasmagun = {
		en = "Disable plasmagun overheat",
		["zh-cn"] = "禁用等离子枪过热效果",
		ru = "Отключение перегрева плазмомёта",
	},
	chaos_daemonhost_ambience = {
		en = "Disable Daemonhost effects",
		["zh-cn"] = "禁用恶魔宿主效果",
		ru = "Отключение эффекта от Демонхоста",
	},
	-- 下面四条按 mod.screenspace_effects 的实际顺序对应，索引不可乱配：
	-- [1] corruptor_ambience  [2] screen_stunned_light  [3] screen_stunned_heavy  [4] screen_blood_splatter
	[mod.screenspace_effects[1]] = {
		en = "Disable corruptor effects",
		["zh-cn"] = "禁用腐化者特效",
		ru = "Отключение эффекта порчи",
	},
	[mod.screenspace_effects[2]] = {
		en = "Disable player stun distortion light",
		["zh-cn"] = "禁用玩家轻度眩晕扭曲",
		ru = "Отключение искажения света при оглушении игрока",
	},
	[mod.screenspace_effects[3]] = {
		en = "Disable player stun distortion heavy",
		["zh-cn"] = "禁用玩家重度眩晕扭曲",
		ru = "Отключение сильного искажения при оглушении игрока",
	},
	[mod.screenspace_effects[4]] = {
		en = "Disable blood splatter",
		["zh-cn"] = "禁用血液飞溅",
		ru = "Отключение брызг крови",
	},
}

for buff_name, template in pairs(BuffTemplates) do
	if template.player_effects then
		localization[buff_name] = localize(buff_name)
	end
end

for mood_type, _ in pairs(mood_types) do
	localization[mood_type] = localize(mood_type)
end

return localization
