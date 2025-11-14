<!DOCTYPE html><!DOCTYPE html><!doctype html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width,initial-scale=1" />
<title>AutoUSDT Invest — Car Investment Platform (All-in-One)</title>
<meta name="description" content="USDT car investment platform (frontend-only). Replace mock flows with a backend to use real funds." />
<style>
  :root{
    --bg: #041029;
    --card: #081524;
    --muted: #98b6c9;
    --accent: #06d6a0;
    --danger: #ff6b6b;
    --glass: rgba(255,255,255,0.03);
    --radius: 12px;
  }
  *{box-sizing:border-box}
  body{
    margin:0;
    min-height:100vh;
    font-family: Inter, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
    background: linear-gradient(180deg,#02141f 0%, #04182a 100%);
    color: #e6f7fb;
    -webkit-font-smoothing:antialiased;
  }
  header.appbar{
    display:flex;
    align-items:center;
    justify-content:space-between;
    gap:12px;
    padding:14px 20px;
    background: linear-gradient(90deg, rgba(0,0,0,0.25), rgba(255,255,255,0.02));
    border-bottom:1px solid rgba(255,255,255,0.02);
    position:sticky;
    top:0;
    z-index:50;
  }
  .brand{display:flex;gap:12px;align-items:center}
  .logo{
    width:48px;height:48px;border-radius:10px;background:linear-gradient(135deg,var(--accent),#7c3aed);display:flex;align-items:center;justify-content:center;font-weight:800;color:#001f1a;
  }
  .container{max-width:1100px;margin:18px auto;padding:12px}
  .grid{display:grid;grid-template-columns:1fr 340px;gap:18px}
  .card{background:var(--card);padding:14px;border-radius:var(--radius);box-shadow:0 8px 30px rgba(0,0,0,0.6)}
  h1,h2,h3{margin:0 0 8px 0}
  small.muted{color:var(--muted);font-size:13px}
  .muted{color:var(--muted)}
  input,select,textarea{
    width:100%;padding:10px;border-radius:10px;border:1px solid rgba(255,255,255,0.03);
    background:transparent;color:inherit;font-size:14px;margin-top:8px;
  }
  button.btn{
    display:inline-block;padding:10px 14px;border-radius:10px;border:none;background:var(--accent);color:#042925;font-weight:700;cursor:pointer;margin-top:10px;
  }
  button.ghost{background:transparent;border:1px solid rgba(255,255,255,0.06);color:var(--muted)}
  .actions{display:flex;gap:8px;flex-wrap:wrap}
  table{width:100%;border-collapse:collapse;margin-top:8px}
  th,td{padding:8px;text-align:left;border-bottom:1px dashed rgba(255,255,255,0.03);font-size:13px}
  .qr-wrap{display:flex;flex-direction:column;align-items:center;gap:6px;padding:10px;background:linear-gradient(180deg, rgba(255,255,255,0.02), transparent);border-radius:10px}
  .qr-wrap img{width:260px;height:auto;border-radius:10px;box-shadow:0 6px 24px rgba(2,6,23,0.6)}
  .small{font-size:13px}
  nav.fixed{position:fixed;bottom:12px;left:50%;transform:translateX(-50%);background:var(--glass);padding:8px;border-radius:40px;display:flex;gap:8px;align-items:center;z-index:40}
  nav.fixed button{background:transparent;border:none;color:var(--muted);padding:8px 12px;border-radius:12px;cursor:pointer}
  nav.fixed button.active{background:rgba(255,255,255,0.03);color:var(--accent);font-weight:700}
  .center{display:flex;justify-content:center;align-items:center}
  .pill{padding:6px 10px;border-radius:999px;background:rgba(255,255,255,0.02);font-weight:700}
  .danger{background:linear-gradient(90deg, rgba(255,0,0,0.06), rgba(255,80,80,0.03));color:var(--danger)}
  .table-scroll{max-height:240px;overflow:auto}
  @media(max-width:980px){.grid{grid-template-columns:1fr}.container{padding:10px}}
  footer.note{color:var(--muted);text-align:center;margin-top:14px;font-size:13px}
  /* Modal */
  .modal{position:fixed;left:0;top:0;right:0;bottom:0;display:flex;align-items:center;justify-content:center;background:rgba(2,6,23,0.6);z-index:200}
  .modal .box{width:380px;max-width:95%;background:var(--card);padding:16px;border-radius:12px}
  .badge{display:inline-block;padding:6px 10px;border-radius:8px;background:rgba(255,255,255,0.02);font-weight:700}
</style>
</head>
<body>

<header class="appbar">
  <div class="brand">
    <div class="logo">SI</div>
    <div>
      <div style="font-weight:800">AutoUSDT — starkInvest</div>
      <small class="muted"></small>
    </div>
  </div>

  <div id="authControls" style="display:flex;gap:8px;align-items:center">
    <div id="userInfo" style="display:none;align-items:center;gap:10px">
      <div class="small muted" id="userEmail"></div>
      <div class="pill" id="userBalance">$0.00</div>
      <button class="ghost" onclick="logout()">Logout</button>
    </div>

    
    <div id="authButtons" style="display:flex;gap:8px">
      <button class="ghost" onclick="openView('login')">Login</button>
      <button class="" onclick="openView('register')">Sign up</button>
    </div>
  </div>
</header>

<main class="container">
  <div class="grid">
    <!-- Main content card -->
    <section class="card" id="mainArea">

      <!-- Views are swapped inside here -->
      <!-- LOGIN -->
      <div id="view-login" class="view">
        <h2>Login</h2>
        <small class="muted">Access your account</small>
        <div style="margin-top:12px">
          <label>Email</label>
          <input id="login_email" placeholder="you@example.com" type="email" />
          <label>Password</label>
          <input id="login_pass" placeholder="Password" type="password" />
          <div class="actions" style="margin-top:8px">
            <button class="btn" onclick="handleLogin()">Login</button>
            <button class="ghost" onclick="openView('register')">Create account</button>
          </div>
          <div class="muted small" style="margin-top:10px">admin: email <code>admin@demo</code> password <code>admin123</code></div>
        </div>
      </div>

      <!-- REGISTER -->
      <div id="view-register" class="view" style="display:none">
        <h2>Create account</h2>
        <small class="muted">We save data locally for this</small>
        <div style="margin-top:12px">
          <label>Full name</label>
          <input id="reg_name" placeholder="Full name" />
          <label>Email</label>
          <input id="reg_email" placeholder="you@example.com" type="email" />
          <label>Password</label>
          <input id="reg_pass" placeholder="Choose a password" type="password" />
          <div class="actions">
            <button class="btn" onclick="handleRegister()">Create account</button>
            <button class="ghost" onclick="openView('login')">Back to login</button>
          </div>
          <div style="margin-top:8px" class="muted small">After creating an account we show a mock email verification step — click Verify to continue. New accounts receive a free <strong>$10</strong> starting balance.</div>
        </div>
      </div>

      <!-- DASHBOARD -->
      <div id="view-dashboard" class="view" style="display:none">
        <div style="display:flex;justify-content:space-between;align-items:center;gap:8px">
          <div>
            <h2>Dashboard</h2>
            <small class="muted">Overview of your wallet & investments</small>
          </div>
          <div style="text-align:right">
            <div class="muted small">Daily passive income</div>
            <div style="font-weight:800;font-size:18px" id="dash_daily">$0.00</div>
          </div>
        </div>

        
        <hr style="margin:12px 0;border-color:rgba(255,255,255,0.03)">

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px">
          <div class="card" style="padding:12px">
            <div class="muted small">Balance</div>
            <div style="font-size:22px;font-weight:800" id="dash_balance">$0.00</div>
            <div style="margin-top:8px"><button class="btn" onclick="openView('deposit')">Deposit</button></div>
          </div>
          <div class="card" style="padding:12px">
            <div class="muted small">Portfolio value</div>
            <div style="font-size:22px;font-weight:800" id="dash_portfolio">$0.00</div>
            <div style="margin-top:8px"><button class="btn" onclick="openView('invest')">Invest Now</button></div>
          </div>
        </div>

        <div style="margin-top:12px" class="card">
          <h3>Your Investments</h3>
          <div class="table-scroll">
            <table id="investTable">
              <thead><tr><th>Car</th><th>Amount</th><th>Joined</th><th>Claimed</th><th>Pending</th><th></th></tr></thead>
              <tbody></tbody>
            </table>
          </div>
        </div>

        <div style="margin-top:12px" class="card">
          <h3>Transactions <small class="muted">(<span id="tx-count">0</span>)</small></h3>
          <div style="display:flex;gap:8px;align-items:center;justify-content:flex-end">
            <button class="ghost" onclick="exportTransactions()">Export CSV</button>
            <button class="ghost" onclick="clearTransactions()">Clear</button>
          </div>
          <div class="table-scroll" style="margin-top:8px">
            <table id="txTable"><thead><tr><th>Date</th><th>Type</th><th>Amount</th><th>Note</th></tr></thead><tbody></tbody></table>
          </div>
        </div>
      </div>

      <!-- DEPOSIT -->
      <div id="view-deposit" class="view" style="display:none">
        <h2>Deposit USDT (TRC20)</h2>
        <small class="muted">Scan the QR or copy the address to deposit. This uses mock confirmation. Minimum deposit: <strong>$50</strong>.</small>

        <div style="margin-top:12px;display:flex;gap:12px;flex-wrap:wrap">
          <div class="qr-wrap card" style="flex:0 0 280px">
            <!--
              Replace src with your hosted image if you're serving files:
              e.g. src="./remitano_qr.png" or a URL.
              If you have the file uploaded in same folder name it remitano_qr.png
            -->
            <img id="deposit_qr" src="remitano_qr.png" alt="Deposit QR (TRC20)">
            <div class="muted small">Network: TRX Tron (TRC20)</div>
          </div>

          <div style="flex:1">
            <div class="card">
              <div class="muted small">Deposit Address</div>
              <div style="margin-top:8px;font-weight:800" id="deposit_address">TR6R47n1i7bnWLJAW5sB8SnjUKJ3Ro3YMd</div>

              <label style="margin-top:10px">Amount (USD)</label>
              <input id="deposit_amount" type="number" placeholder="Minimum 50">

              <label>Reference / Note (optional)</label>
              <input id="deposit_note" placeholder="Reference or TX id">

              <div style="display:flex;gap:8px;margin-top:10px">
                <button class="btn" onclick="openDepositConfirm()">Simulate Deposit</button>
                <button class="ghost" onclick="copyText('deposit_address')">Copy Address</button>
              </div>

              <small class="muted" style="display:block;margin-top:10px">This is a demo. For production replace the mock confirmation flow with server-side deposit verification (watch blockchain txs or use an API). Minimum deposit is $50.</small>
            </div>
          </div>
        </div>
      </div>

      <!-- INVEST -->
      <div id="view-invest" class="view" style="display:none">
        <h2>Invest in Cars</h2>
        <small class="muted">Select a car pool and invest. Pools can be partially funded by many investors.</small>

        <div style="margin-top:12px" id="carsList"></div>
      </div>

      <!-- WITHDRAW -->
      <div id="view-withdraw" class="view" style="display:none">
        <h2>Withdraw</h2>
        <div class="card">
          <label>Amount (USD)</label>
          <input id="withdraw_amt" type="number" placeholder="Amount to withdraw (min 50)">
          <label>USDT Address (TRC20)</label>
          <input id="withdraw_addr" placeholder="TRC20 address (start with T...)">
          <div style="display:flex;gap:8px;margin-top:8px">
            <button class="btn" onclick="requestWithdraw()">Request Withdraw</button>
            <button class="ghost" onclick="openView('dashboard')">Cancel</button>
          </div>
          <small class="muted" style="display:block;margin-top:8px">Withdrawals are simulated in this demo. Minimum withdrawal amount is <strong>$50</strong>. For production, implement backend withdrawal queue & approvals.</small>
        </div>
      </div>

      <!-- ADMIN -->
      <div id="view-admin" class="view" style="display:none">
        <h2>Admin Panel</h2>
        <small class="muted">Protected by admin password. Use carefully.</small>
        <div style="margin-top:12px;display:flex;gap:12px">
          <div class="card" style="flex:1">
            <h3>Users</h3>
            <div class="table-scroll" style="max-height:260px;overflow:auto">
              <table id="adminUsers"><thead><tr><th>Name</th><th>Email</th><th>Balance</th><th>Actions</th></tr></thead><tbody></tbody></table>
            </div>
          </div>

          <div class="card" style="width:320px">
            <h3>Add Car Listing</h3>
            <label>Title</label><input id="car_title" placeholder="e.g. Toyota Corolla 2018">
            <label>Price (USD)</label><input id="car_price" type="number" placeholder="15000">
            <label>Target funding (USD)</label><input id="car_target" type="number" placeholder="15000">
            <label>Min invest</label><input id="car_min" type="number" placeholder="50">
            <label>APR %</label><input id="car_apr" type="number" placeholder="12">
            <label>Duration (days)</label><input id="car_days" type="number" placeholder="365">
            <label>Image URL (optional)</label><input id="car_img" placeholder="https://...">
            <div style="margin-top:8px"><button class="btn" onclick="adminAddCar()">Add Car</button></div>
          </div>
        </div>
      </div>

    </section>

    <!-- Sidebar -->
    <aside class="card">
      <div style="display:flex;justify-content:space-between;align-items:center">
        <div>
          <div class="muted small">Quick balance</div>
          <div style="font-weight:800;font-size:18px" id="side_balance">$0.00</div>
        </div>
        <div style="text-align:right">
          <div class="muted small">Daily</div>
          <div id="side_daily">$0.00</div>
        </div>
      </div>

      <hr style="margin:12px 0;border-color:rgba(255,255,255,0.03)">

      <div style="display:flex;flex-direction:column;gap:8px">
        <button class="btn" onclick="openView('deposit')">Deposit</button>
        <button class="btn" onclick="openView('invest')">Invest</button>
        <button class="ghost" onclick="openView('withdraw')">Withdraw</button>
        <button class="ghost" onclick="openAdminLogin()">Admin</button>
      </div>

      <hr style="margin:12px 0;border-color:rgba(255,255,255,0.03)">

      <div>
        <h3 style="margin:0">About</h3>
        <small class="muted">This is a client-side app. For production you must:</small>
        <ul class="muted small" style="padding-left:18px">
          <li>Move all auth & balances to server</li>
          <li>Verify deposits on blockchain (listen to TRC20 contract or use an API)</li>
          <li>Implement KYC & anti-fraud</li>
          <li>Use secure cold-wallet flows for withdrawals</li>
        </ul>
      </div>
    </aside>
  </div>

  <footer class="note">site — use real funds until you integrate secure backend & payment verification</footer>
</main>

<!-- Floating nav -->
<nav class="fixed" role="navigation">
  <button class="active" data-view="dashboard" onclick="openView('dashboard')">Dashboard</button>
  <button data-view="deposit" onclick="openView('deposit')">Deposit</button>
  <button data-view="invest" onclick="openView('invest')">Invest</button>
  <button data-view="withdraw" onclick="openView('withdraw')">Withdraw</button>
  <button data-view="admin" onclick="openAdminLogin()">Admin</button>
</nav>

<!-- Deposit confirmation modal (mock) -->
<div id="modal_confirm" class="modal" style="display:none">
  <div class="box">
    <h3>Confirm Deposit</h3>
    <p class="muted small">We will simulate a deposit confirmation. In production this should check the blockchain txid or payment API.</p>
    <label>Amount</label><input id="modal_dep_amt" type="number" placeholder="Amount deposited">
    <label>Reference / TX id (optional)</label><input id="modal_dep_ref" placeholder="txid or note">
    <div style="display:flex;gap:10px;margin-top:10px">
      <button class="btn" onclick="confirmDeposit()">Confirm (simulate)</button>
      <button class="ghost" onclick="closeModal('modal_confirm')">Cancel</button>
    </div>
  </div>
</div>

<!-- Admin login modal -->
<div id="modal_admin" class="modal" style="display:none">
  <div class="box">
    <h3>Admin Login</h3>
    <input id="admin_pass" placeholder="Admin password" type="password" />
    <div style="display:flex;gap:8px;margin-top:8px">
      <button class="btn" onclick="doAdminLogin()">Enter</button>
      <button class="ghost" onclick="closeModal('modal_admin')">Cancel</button>
    </div>
    <div class="muted small" style="margin-top:8px">Use password <code>admin123</code> for access.</div>
  </div>
</div>

<!-- Email verification mock modal -->
<div id="modal_verify" class="modal" style="display:none">
  <div class="box">
    <h3>Email verification</h3>
    <p class="muted small">A verification code was \"sent\" to your email . Enter below.</p>
    <input id="verify_code" placeholder="Enter code (demo: 123456)">
    <div style="display:flex;gap:8px;margin-top:8px">
      <button class="btn" onclick="completeVerification()">Verify</button>
      <button class="ghost" onclick="closeModal('modal_verify')">Cancel</button>
    </div>
  </div>
</div>

<script>
/* ============================
   All-in-One Client Logic
   - LocalStorage-backed demo (keys prefixed with ci_)
   - Replace mock flows (marked) with real backend endpoints
   ============================ */

/* ---------- Storage helpers ---------- */
const LS = {
  USERS: 'ci_users',
  SESSION: 'ci_session', // {userId}
  CARS: 'ci_cars',
  TXS: 'ci_txs'
};

function load(key){ try{ return JSON.parse(localStorage.getItem(key)) || null } catch(e){ return null } }
function save(key, val){ localStorage.setItem(key, JSON.stringify(val)) }

/* ---------- Initialize default data ---------- */
function ensureSeed(){
  if(!load(LS.CARS)){
    const sampleCars = [
      {id:1,title:'Toyota Corolla 2018',price:15000,target:15000,minInvest:50,apr:12,durationDays:365,img:'',funded:0,status:'open',investors:[],revenueStart:null},
      {id:2,title:'Honda Civic 2019',price:22000,target:22000,minInvest:100,apr:14,durationDays:365,img:'',funded:0,status:'open',investors:[],revenueStart:null},
      {id:3,title:'Tesla Model 3 2020',price:40000,target:40000,minInvest:500,apr:18,durationDays:365,img:'',funded:0,status:'open',investors:[],revenueStart:null}
    ];
    save(LS.CARS, sampleCars);
  }
  if(!load(LS.USERS)){
    // seed with demo admin user
    const demoUsers = [
      {id:1,name:'Admin',email:'admin@demo',password:'admin123',balance:1000,investments:[],transactions:[]}
    ];
    save(LS.USERS, demoUsers);
  }
  if(!load(LS.TXS)) save(LS.TXS, []);
}
ensureSeed();

/* ---------- User & session helpers ---------- */
function users(){ return load(LS.USERS) || [] }
function setUsers(u){ save(LS.USERS, u) }
function getUserByEmail(email){ return users().find(x=>x.email===email) }
function getUserById(id){ return users().find(x=>x.id===id) }
function currentSession(){ const s = load(LS.SESSION); if(!s) return null; return getUserById(s.userId) }
function setSession(user){ save(LS.SESSION, {userId: user.id}); renderAuth(); openView('dashboard') }
function clearSession(){ localStorage.removeItem(LS.SESSION); renderAuth(); openView('login') }

/* ---------- Transactions ---------- */
function txs(){ return load(LS.TXS) || [] }
function addTx(type, amount, note){
  const t = {id: Date.now(), date: new Date().toISOString(), type, amount: Number(amount), note};
  const arr = txs(); arr.unshift(t); save(LS.TXS, arr);
  // also push to user's transactions
  const me = currentSession();
  if(me){ const u = getUserById(me.id); u.transactions = u.transactions || []; u.transactions.unshift(t); updateUser(u); }
  renderTransactions();
}
function renderTransactions(){
  const table = document.querySelector('#txTable tbody');
  table.innerHTML = '';
  const arr = txs();
  arr.slice(0,200).forEach(t=>{
    const tr = document.createElement('tr');
    tr.innerHTML = `<td>${new Date(t.date).toLocaleString()}</td><td>${t.type}</td><td>${fmt(t.amount)}</td><td class="muted">${t.note||''}</td>`;
    table.appendChild(tr);
  });
  document.getElementById('tx-count').innerText = arr.length;
}

/* ---------- User updates ---------- */
function updateUser(updated){
  const all = users();
  const idx = all.findIndex(u=>u.id===updated.id);
  if(idx>=0) all[idx]=updated; else all.push(updated);
  setUsers(all);
  renderAuth();
  renderDashboard();
  renderSidebar();
  renderAdminUsers();
}

/* ---------- Formatting ---------- */
function fmt(n){ return Number(n||0).toFixed(2) }

/* ---------- Auth flows ---------- */
function handleRegister(){
  const name = document.getElementById('reg_name').value.trim();
  const email = document.getElementById('reg_email').value.trim().toLowerCase();
  const pass = document.getElementById('reg_pass').value;
  if(!name||!email||!pass){ alert('All fields required'); return; }
  if(getUserByEmail(email)){ alert('Email already used'); return; }
  // give new users free $10 starting balance
  const u = { id: Date.now(), name, email, password: pass, balance: 10, investments: [], transactions: [] };
  const all = users(); all.push(u); setUsers(all);
  // send mock verification
  openModal('modal_verify'); // prompt for code (demo 123456)
  // store pending registration email temporarily
  localStorage.setItem('ci_pending_reg', JSON.stringify(u));
}
function completeVerification(){
  const code = document.getElementById('verify_code').value.trim();
  if(code !== '123456'){ alert('Invalid code (demo code is 123456)'); return; }
  const pending = JSON.parse(localStorage.getItem('ci_pending_reg') || 'null');
  if(!pending){ alert('No pending registration'); closeModal('modal_verify'); return; }
  // finalize registration
  const all = users(); if(!all.find(x=>x.id===pending.id)) { all.push(pending); setUsers(all); }
  localStorage.removeItem('ci_pending_reg');
  closeModal('modal_verify');
  alert('Email verified — you can now login (your account has a free $10 starting balance).');
  openView('login');
}
function handleLogin(){
  const email = document.getElementById('login_email').value.trim().toLowerCase();
  const pass = document.getElementById('login_pass').value;
  const u = getUserByEmail(email);
  if(!u || u.password !== pass){ alert('Invalid credentials'); return; }
  setSession(u);
  renderDashboard();
}
function logout(){ clearSession(); openView('login'); }

/* ---------- Views & render ---------- */
function openView(name){
  // show nav active
  document.querySelectorAll('nav.fixed button').forEach(b => b.classList.toggle('active', b.dataset.view === name));
  // hide all views
  document.querySelectorAll('.view').forEach(v => v.style.display = 'none');
  // show view
  const v = document.getElementById('view-' + name);
  if(v) v.style.display = 'block';
  // special handling
  if(name === 'dashboard') renderDashboard();
  if(name === 'invest') renderCars();
  if(name === 'deposit') renderDeposit();
  if(name === 'withdraw') renderWithdraw();
  // ensure header auth updated
  renderAuth();
}
function renderAuth(){
  const me = currentSession();
  document.getElementById('authButtons').style.display = me ? 'none' : 'flex';
  document.getElementById('userInfo').style.display = me ? 'flex' : 'none';
  if(me){
    document.getElementById('userEmail').innerText = me.name || me.email;
    document.getElementById('userBalance').innerText = '$' + fmt(me.balance || 0);
  }
}

/* ---------- Dashboard rendering ---------- */
function renderDashboard(){
  const me = currentSession();
  if(!me) return;
  // compute daily income across investments (based on each car APR portion)
  const carsArr = load(LS.CARS) || [];
  let dailyTotal = 0;
  me.investments = me.investments || [];
  me.investments.forEach(inv => {
    const car = carsArr.find(c=>c.id === inv.carId);
    if(!car) return;
    // daily earn = (investment_amount * apr%) / 365
    dailyTotal += (inv.amount * (car.apr/100)) / 365;
  });
  document.getElementById('dash_daily').innerText = '$' + fmt(dailyTotal);
  document.getElementById('dash_balance').innerText = '$' + fmt(me.balance || 0);
  document.getElementById('dash_portfolio').innerText = '$' + fmt(me.investments.reduce((s,i)=>s+i.amount,0));
  document.getElementById('side_balance').innerText = '$' + fmt(me.balance || 0);
  document.getElementById('side_daily').innerText = '$' + fmt(dailyTotal);
  // investments table
  const tbody = document.querySelector('#investTable tbody');
  tbody.innerHTML = '';
  me.investments.forEach(inv => {
    const car = (load(LS.CARS) || []).find(c=>c.id === inv.carId) || {title:'Unknown',apr:0,funded:0};
    const pending = calcPendingForInvestment(inv, car);
    const tr = document.createElement('tr');
    tr.innerHTML = `<td>${car.title}</td><td>${fmt(inv.amount)}</td><td>${new Date(inv.joined).toLocaleDateString()}</td><td>${fmt(inv.claimedEarnings||0)}</td><td>${fmt(pending)}</td>
                    <td><button class="ghost" onclick="claimForInvestment(${inv.carId})">Claim</button></td>`;
    tbody.appendChild(tr);
  });
  renderTransactions();
}

/* ---------- Deposit (mock) ---------- */
function renderDeposit(){
  // nothing heavy for now
  document.getElementById('deposit_qr').onerror = function(){ // fallback to inline SVG if image missing
    this.src = 'data:image/svg+xml;utf8,' + encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" width="260" height="260"><rect width="100%" height="100%" fill="#fff"/><text x="50%" y="50%" dominant-baseline="middle" text-anchor="middle" fill="#111">QR</text></svg>`);
  };
}
function openDepositConfirm(){
  // Show modal to simulate deposit
  document.getElementById('modal_dep_amt').value = document.getElementById('deposit_amount').value || '';
  document.getElementById('modal_dep_ref').value = document.getElementById('deposit_note').value || '';
  openModal('modal_confirm');
}
function confirmDeposit(){
  const amt = Number(document.getElementById('modal_dep_amt').value || 0);
  const ref = document.getElementById('modal_dep_ref').value || '';
  if(!amt || amt <= 0){ alert('Enter amount'); return; }
  // enforce minimum deposit of $50
  if(amt < 50){ alert('Minimum deposit is $50'); return; }
  closeModal('modal_confirm');
  // mock flow: credit user's balance and add tx
  const me = currentSession();
  if(!me){ alert('Login required'); return; }
  me.balance = (me.balance || 0) + amt;
  addTx('deposit', amt, 'Deposit (mock) ' + (ref ? 'ref:' + ref : ''));
  updateUser(me);
  alert('Deposit confirmed (simulated). Balance credited.');
}

/* ---------- Withdraw (mock) ---------- */
function renderWithdraw(){ /* nothing */ }
function requestWithdraw(){
  const amt = Number(document.getElementById('withdraw_amt').value || 0);
  const addr = document.getElementById('withdraw_addr').value.trim();
  const me = currentSession();
  if(!me){ alert('Login required'); return; }
  if(!amt || amt<=0){ alert('Enter amount'); return; }
  // enforce minimum withdrawal of $50
  if(amt < 50){ alert('Minimum withdrawal is $50'); return; }
  if(amt > (me.balance || 0)){ alert('Insufficient balance'); return; }
  if(!addr || addr.length < 10){ alert('Enter valid address'); return; }
  // mock: subtract immediately and record tx
  me.balance -= amt;
  addTx('withdraw', -amt, 'Withdraw request to ' + addr);
  updateUser(me);
  alert('Withdraw request created (simulated). For production, implement backend withdrawal queue & approvals.');
  openView('dashboard');
}

/* ---------- Car & Investment logic ---------- */
function cars(){ return load(LS.CARS) || [] }
function saveCars(arr){ save(LS.CARS, arr) }
function renderCars(){
  const list = document.getElementById('carsList');
  list.innerHTML = '';
  cars().forEach(car=>{
    const progress = Math.min(100, (car.funded / car.target) * 100 || 0);
    // build card
    const div = document.createElement('div');
    div.className = 'card';
    div.style.marginBottom = '12px';
    div.innerHTML = `
      <div style="display:flex;justify-content:space-between;align-items:center">
        <div>
          <strong>${car.title}</strong>
          <div class="muted small">${fmt(car.funded)} funded of ${fmt(car.target)} — Min invest ${fmt(car.minInvest)}</div>
          <div class="muted small">APR ${car.apr}% — ${car.durationDays} days</div>
        </div>
        <div style="text-align:right">
          <div style="font-weight:800">${car.status === 'active' ? '<span class="badge">Active</span>' : '<span class="badge">Open</span>'}</div>
          <div class="muted small">${Math.round(progress)}%</div>
        </div>
      </div>
      <hr style="margin:10px 0;border-color:rgba(255,255,255,0.03)">
      <div style="display:flex;gap:8px;align-items:center">
        <input id="invest_amt_${car.id}" type="number" placeholder="Amount (min ${car.minInvest})" style="flex:1" />
        <button class="btn" onclick="doInvest(${car.id})">Invest</button>
      </div>
    `;
    list.appendChild(div);
  });
}
function doInvest(carId){
  const amount = Number(document.getElementById('invest_amt_' + carId).value || 0);
  const me = currentSession();
  if(!me){ alert('Please login'); return; }
  const car = cars().find(c=>c.id===carId);
  if(!car){ alert('Car not found'); return; }
  if(amount < car.minInvest){ alert('Amount below min invest'); return; }
  if(amount > (me.balance || 0)){ alert('Insufficient balance'); return; }
  // deduct and create investment
  me.balance -= amount;
  me.investments = me.investments || [];
  const inv = { invId: Date.now(), carId: car.id, amount, joined: new Date().toISOString(), claimedEarnings: 0 };
  me.investments.push(inv);
  addTx('invest', -amount, `Invested in ${car.title}`);
  // update car pool
  car.funded = (car.funded || 0) + amount;
  car.investors = car.investors || [];
  car.investors.push({ userId: me.id, amount });
  // recalc shares
  car.investors = car.investors.map(x => ({...x, share: x.amount / car.funded}));
  // activate if fully funded
  if(car.funded >= car.target && car.status === 'open'){
    car.status = 'active';
    car.revenueStart = new Date().toISOString();
  }
  saveCars(cars());
  updateUser(me);
  alert('Investment successful. Good luck!');
  renderCars();
  renderDashboard();
}

/* calculate total earnings accrued for a car since revenueStart (simple linear model) */
function calcCarEarnings(car){
  if(car.status !== 'active' || !car.revenueStart) return 0;
  const start = new Date(car.revenueStart);
  const now = new Date();
  const days = (now - start) / (1000*60*60*24);
  const daysUsed = Math.min(days, car.durationDays || 0);
  const total = car.price * (car.apr/100) * (daysUsed / 365);
  return Math.max(0, total);
}

/* calculate pending earnings for a user's investment on a specific car */
function calcPendingForInvestment(inv, car){
  if(!car || car.status !== 'active') return 0;
  const totalCar = calcCarEarnings(car);
  // user's share is amount / total funded
  const share = inv.amount / (car.funded || 1);
  const owed = totalCar * share;
  const pending = owed - (inv.claimedEarnings || 0);
  return Math.max(0, pending);
}

/* claim earnings for all investments in a given car for current user */
function claimForInvestment(carId){
  const me = currentSession();
  if(!me){ alert('Login required'); return; }
  const car = cars().find(c=>c.id===carId);
  if(!car || car.status !== 'active'){ alert('Car not active'); return; }
  let totalClaimed = 0;
  (me.investments || []).forEach(inv => {
    if(inv.carId === carId){
      const pending = calcPendingForInvestment(inv, car);
      if(pending > 0){
        inv.claimedEarnings = (inv.claimedEarnings || 0) + pending;
        totalClaimed += pending;
      }
    }
  });
  if(totalClaimed > 0){
    me.balance += totalClaimed;
    addTx('claim', totalClaimed, `Claim earnings from ${car.title}`);
    updateUser(me);
    alert('Claimed: $' + fmt(totalClaimed));
  } else alert('No earnings to claim');
  renderDashboard();
}

/* claim all earnings across all cars */
function claimAll(){
  const me = currentSession();
  if(!me){ alert('Login required'); return; }
  let totalClaimed = 0;
  (me.investments || []).forEach(inv=>{
    const car = cars().find(c=>c.id===inv.carId);
    if(car && car.status === 'active'){
      const pending = calcPendingForInvestment(inv, car);
      if(pending > 0){
        inv.claimedEarnings = (inv.claimedEarnings || 0) + pending;
        totalClaimed += pending;
      }
    }
  });
  if(totalClaimed>0){
    me.balance += totalClaimed;
    addTx('claim', totalClaimed, 'Claim all earnings');
    updateUser(me);
    alert('Claimed total: $' + fmt(totalClaimed));
  } else alert('No earnings available');
  renderDashboard();
}

/* ---------- Admin flows ---------- */
function openAdminLogin(){ openModal('modal_admin'); }
function doAdminLogin(){
  const pass = document.getElementById('admin_pass').value;
  if(pass === 'admin123'){ closeModal('modal_admin'); openView('admin'); renderAdminUsers(); } else alert('Wrong admin password'); 
}
function renderAdminUsers(){
  const tbody = document.querySelector('#adminUsers tbody');
  tbody.innerHTML = '';
  users().forEach(u=>{
    const tr = document.createElement('tr');
    tr.innerHTML = `<td>${u.name||'-'}</td><td>${u.email}</td><td>${fmt(u.balance||0)}</td>
      <td>
        <button class="ghost" onclick='adminEdit(${u.id})'>Edit</button>
        <button class="ghost danger" onclick='adminDelete(${u.id})'>Delete</button>
      </td>`;
    tbody.appendChild(tr);
  });
}
function adminAddCar(){
  const title = document.getElementById('car_title').value.trim();
  const price = Number(document.getElementById('car_price').value||0);
  const target = Number(document.getElementById('car_target').value||0);
  const min = Number(document.getElementById('car_min').value||0);
  const apr = Number(document.getElementById('car_apr').value||0);
  const days = Number(document.getElementById('car_days').value||0);
  const img = document.getElementById('car_img').value.trim();
  if(!title||!price||!target||!min||!apr||!days) return alert('Fill all fields');
  const arr = cars();
  const id = arr.length ? Math.max(...arr.map(c=>c.id))+1 : 1;
  arr.push({id,title,price,target,minInvest:min,apr,durationDays:days,img,funded:0,status:'open',investors:[],revenueStart:null});
  saveCars(arr);
  alert('Car added');
  document.getElementById('car_title').value='';
  renderCars();
  renderAdminUsers();
}
function adminEdit(userId){
  const u = getUserById(userId);
  if(!u) return;
  const newBal = Number(prompt('Set new balance for ' + u.email, u.balance || 0));
  if(!isNaN(newBal)){ u.balance = newBal; updateUser(u); renderAdminUsers(); }
}
function adminDelete(userId){
  if(!confirm('Delete user?')) return;
  let arr = users().filter(u=>u.id !== userId);
  setUsers(arr);
  renderAdminUsers();
}
function resetUser(){
  const me = currentSession();
  if(!me) return;
  me.balance = 0; me.investments=[]; me.transactions=[];
  updateUser(me);
  alert('Your account was reset (demo)');
}

/* ---------- Helpers ---------- */
function openModal(id){ document.getElementById(id).style.display = 'flex' }
function closeModal(id){ document.getElementById(id).style.display = 'none' }
function fmt(n){ return Number(n||0).toFixed(2) }
function copyText(id){
  const el = document.getElementById(id);
  if(!el) return;
  const text = el.innerText || el.value || '';
  navigator.clipboard?.writeText(text).then(()=> alert('Copied to clipboard'));
}

/* ---------- Export / transactions ---------- */
function exportTransactions(){
  const rows = txs();
  if(!rows.length){ alert('No transactions'); return; }
  const csv = ['Date,Type,Amount,Note', ...rows.map(r => [new Date(r.date).toLocaleString(), r.type, r.amount, `"${(r.note||'').replace(/"/g,'""')}"`].join(','))].join('\n');
  const blob = new Blob([csv], {type:'text/csv'});
  const url = URL.createObjectURL(blob);
  const a = document.createElement('a'); a.href = url; a.download = 'transactions.csv'; a.click();
  URL.revokeObjectURL(url);
}

/* ---------- Clear txs ---------- */
function clearTransactions(){ if(confirm('Clear all transactions?')){ save(LS.TXS, []); renderTransactions(); alert('Cleared'); } }

/* ---------- Utilities for pending earnings calculation ---------- */
/* Calculate pending earnings for a single investment (uses current car earnings) */
function calcPendingForInvestment(inv, car){ return Math.max(0, calcPendingForInvestmentNative(inv, car)); }
function calcPendingForInvestmentNative(inv, car){
  if(!car || car.status !== 'active') return 0;
  const total = calcCarEarnings(car);
  const userShare = inv.amount / (car.funded || 1);
  const owed = total * userShare;
  const pending = owed - (inv.claimedEarnings || 0);
  return pending;
}

/* Claim for current user by car ID (UI wrapper) */
function claimForInvestment(carId){
  claimForInvestmentInternal(carId);
}
function claimForInvestmentInternal(carId){
  const me = currentSession();
  if(!me){ alert('Login required'); return; }
  const car = cars().find(c=>c.id===carId);
  if(!car) return alert('Car not found');
  let totalClaimed = 0;
  (me.investments || []).forEach(inv => {
    if(inv.carId === car.id){
      const pending = calcPendingForInvestmentNative(inv, car);
      if(pending > 0){
        inv.claimedEarnings = (inv.claimedEarnings || 0) + pending;
        totalClaimed += pending;
      }
    }
  });
  if(totalClaimed > 0){
    me.balance += totalClaimed;
    addTx('claim', totalClaimed, 'Claim from ' + car.title);
    updateUser(me);
    alert('Claimed: $' + fmt(totalClaimed));
  } else alert('No earnings to claim');
  renderDashboard();
}

/* Claim all wrapper */
function claimAllUI(){ claimAll(); }

/* ---------- Common render & boot ---------- */
function renderSidebar(){ const me = currentSession(); document.getElementById('side_balance').innerText = '$' + fmt(me?.balance || 0); document.getElementById('side_daily').innerText = '$' + fmt(me ? (me.investments || []).reduce((s,inv)=>{ const car = cars().find(c=>c.id===inv.carId); return s + (car ? (inv.amount * (car.apr/100) / 365) : 0) },0) : 0); }
function renderDeposit(){ /* placeholder for future */ }
function renderAuthControls(){ renderAuth(); }

// initial view
renderAuth();
renderCars();
renderTransactions();

// If session present show dashboard
if(currentSession()) openView('dashboard'); else openView('login');

/* Auto-refresh earnings display every 10s while app open */
setInterval(()=>{ if(currentSession()) renderDashboard(); }, 10000);

/* ============================
   BACKEND INTEGRATION NOTES
   - To go live: implement server endpoints for:
     * POST /auth/register, /auth/login
     * POST /payments/webhook (listen to TRC20 txs)
     * GET /cars, POST /cars (admin)
     * POST /invest, POST /claim, POST /withdraw (server validates & signs)
   - For deposits: verify TX on Tron blockchain (TRC20 USDT) using block explorer APIs or run a full node
   - For withdrawals: implement a safe withdrawal queue and cold-wallet process
   - For real-time: consider Firebase + Cloud Functions or Node.js + PostgreSQL
   ============================ */
</script>

</body>
</html>

<html>
<head>
  <meta http-equiv="CONTENT-TYPE" content="text/html; charset=UTF-8">


<html>
<head>
  <meta http-equiv="CONTENT-TYPE" content="text/html; charset=UTF-8">
