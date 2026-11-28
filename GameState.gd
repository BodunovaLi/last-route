extends Node

var fountain_turned_off := false
var has_fountain_key := false
var time_switch_position: Variant = null
var door_open := false

var chest_quest_started := false
var chest_reward_claimed := false
var coins := 0
var chest_position: Variant = null

var crystals := 0
var inventory: Array[String] = []

var past_tree_crystal_taken := false

var claimed_merchant_crystals: Array[String] = []

var gate_crystal_taken := false

var lighthouse_activated := false
