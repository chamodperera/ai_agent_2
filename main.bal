import ballerina/ai;
import ballerina/http;

listener ai:Listener test_agentListener = new (listenOn = check http:getDefaultListener());

service /test_agent on test_agentListener {
    private final ai:Agent test_agentAgent;

    function init() returns error? {
        self.test_agentAgent = check new (
            systemPrompt = {role: string ``, instructions: string ``}, model = test_agentModel, tools = []
        );
    }

    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check self.test_agentAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}
