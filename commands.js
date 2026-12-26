
const { SlashCommandBuilder } = require("discord.js");

const commands = [
  new SlashCommandBuilder()
    .setName("ping")
    .setDescription("Check PVP VPS Bot status"),

  new SlashCommandBuilder()
    .setName("help")
    .setDescription("Show all PVP VPS Bot commands"),

  new SlashCommandBuilder()
    .setName("create")
    .setDescription("Create a VPS"),

  new SlashCommandBuilder()
    .setName("start")
    .setDescription("Start your VPS"),

  new SlashCommandBuilder()
    .setName("stop")
    .setDescription("Stop your VPS"),

  new SlashCommandBuilder()
    .setName("restart")
    .setDescription("Restart your VPS"),

  new SlashCommandBuilder()
    .setName("list")
    .setDescription("List your VPS servers")
];

module.exports = commands.map(command => command.toJSON());
