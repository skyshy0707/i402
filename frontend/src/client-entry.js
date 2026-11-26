import application from './main.js'

const { app, router, store } = application()

const storeInitialState = window.INITIAL_DATA

if (storeInitialState){
    store.replaceState(storeInitialState)
}
app.mount('#app')