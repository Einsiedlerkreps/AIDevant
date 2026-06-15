import ballerina/ai;

final ai:Agent hotelFinderAssistantAgent = check new (
    systemPrompt = {role: string `HotelFinderAssistant`, instructions: string ``}, model = wso2ModelProvider, tools = []
);
