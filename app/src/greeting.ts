import { app } from '@azure/functions'
import { sayHello } from '@local/hello-lib'

app.http('greeting', {
    methods: ['GET'],

    handler: async () => {
        return {
            body: sayHello()
        }
    }
})
