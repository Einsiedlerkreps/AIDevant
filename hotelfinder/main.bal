import ballerina/ai;
import ballerina/http;

listener http:Listener chatAgentListener = new ();

service /hotelFinderAssistant on chatAgentListener {
    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check hotelFinderAssistantAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
