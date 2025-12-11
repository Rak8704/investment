<!-- Bottom Navigations -->
<div class="bottom-nav">
    <div>
        <a href="{{route('dashboard')}}" class="{{ menuActive(['dashboard']) }}">
            <iconify-icon width="20" icon="fluent:home-20-filled"></iconify-icon>
            <p>Home</p>
        </a>

        <a href="{{ route('product') }}" class="{{ menuActive(['product']) }}">
            <iconify-icon width="20" icon="pepicons-pencil:motorcycle-circle-filled"></iconify-icon>
            <p>Order</p>
        </a>

        <a href="{{ route('user.team') }}" class="{{ menuActive(['user.team', 'share']) }}">
            <iconify-icon width="23" icon="fa-solid:users"></iconify-icon>
            <p>Team</p>
        </a>

        <a href="{{ route('my.profile') }}" class="{{ menuActive(['my.profile', 'user.change-password', 'user.card', 'user.vip', 'user.checkin', 'earning', 'balance.record', 'user.task', 'user.withdraw.ledger', 'user.payment.ledger']) }}">
            <iconify-icon width="20" icon="mingcute:user-5-fill"></iconify-icon>
            <p>Mine</p>
        </a>
    </div>
</div>
<!-- end bottom navigations -->