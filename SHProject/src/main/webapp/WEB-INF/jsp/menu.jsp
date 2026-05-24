<%
	String context = request.getContextPath();
%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<link href="<%=context%>/css/accordion.css" rel="stylesheet">
<script src="<%=context%>/js/jquery.accordion.js"></script>
<script src="<%=context%>/js/raphael-2.1.4.min.js"></script>
<script src="<%=context%>/js/justgage.js"></script>

<style>
    *, *::before, *::after {
        box-sizing: border-box;
    }

    /* -- Layout shell -- */
    .content-wrapper {
        display: flex;
        flex-direction: row;
        width: 100%;
        position: relative;
    }

    /* -- Left menu: collapsed = 75px, expanded = 300px -- */
    #multiple.leftpart {
        width: 75px;
        flex: 0 0 75px;       /* flex-basis drives the layout; does NOT overflow */
        overflow: hidden;     /* clips inner content */
        transition: flex-basis 0.35s ease, width 0.35s ease;
        position: relative;
        z-index: 1;
    }

    #multiple.leftpart.visible {
        width: 300px;
        flex: 0 0 300px;
    }

    /* Inner menu is always 300px wide; parent clips it */
    .outermenu {
        width: 300px;
        min-width: 300px;
        overflow-x: hidden;
        overflow-y: auto;
    }

    /* -- Right content: fills all space left by menu -- */
    .rightpart {
        flex: 1 1 0%;
        min-width: 0;         /* critical: prevents flex child from overflowing */
        overflow-y: auto;
        overflow-x: hidden;
        position: relative;
        z-index: 0;
    }

    /* -- Menu item links -- */
    #multiple [data-control],
    #multiple article a {
        display: flex;
        flex-direction: row;
        align-items: center;
        white-space: nowrap;
        overflow: hidden;
        padding: 10px 12px;
        text-decoration: none;
        color: #fff;
        width: 300px;         /* fixed; clipped by parent */
    }

    /* -- Icon: always 51px so it's centred in the 75px collapsed menu -- */
    #multiple [data-control] > span:first-child,
    #multiple article a > span:first-child {
        display: flex;
        align-items: center;
        justify-content: center;
        min-width: 51px;
        width: 51px;
        height: 44px;
        flex-shrink: 0;
    }

    #multiple [data-control] > span:first-child img,
    #multiple article a > span:first-child img {
        max-width: 28px;
        max-height: 28px;
    }

    /* -- Label: slides in/out with the parent -- */
    .menu-label {
        margin-left: 10px;
        overflow: hidden;
        white-space: nowrap;
    }
</style>

<script>
    $(document).ready(function () {

        $('#multiple [data-accordion]').accordion({
            singleOpen: true
        });

        var hide_menu = $('#multiple');

        function setHeights() {
            var h = $(window).height() - $('.headerpart').height();
            $('.rightpart').height(h);
            $('.outermenu').height(h);
        }

        setHeights();

        $('#btn-toggle').click(function () {
            hide_menu.toggleClass('visible');
            $('.content-wrapper').toggleClass('ps-active');
        });

        $(window).resize(function () {
            setHeights();
        });
    });
</script>

<div id="multiple" data-accordion-group class="leftpart">
    <div class="outermenu">

        <section data-accordion>
            <a href="#" data-control>
                <span><img src="<%=context%>/images/icn_user.png" alt="Users"></span>
                <span class="menu-label">Users</span>
            </a>
            <div data-content>
                <article>
                    <a href="<%=context%>/user/form.do">
                        <span><img src="<%=context%>/images/icn_mange_user.png" alt=""></span>
                        <span class="menu-label">Create User</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/user/view.do">
                        <span><img src="<%=context%>/images/icn_list_user.png" alt=""></span>
                        <span class="menu-label">View User</span>
                    </a>
                </article>
            </div>
        </section>

        <section data-accordion>
            <a href="#" data-control>
                <span><img src="<%=context%>/images/icn_previllages.png" alt="Invoice"></span>
                <span class="menu-label">Invoice</span>
            </a>
            <div data-content>
                <article>
                    <a href="<%=context%>/invoice/invoice.do">
                        <span><img src="<%=context%>/images/icn_credit_invoice.png" alt=""></span>
                        <span class="menu-label">Credit Invoice</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/invoice/view.do">
                        <span><img src="<%=context%>/images/icn_list_invoice.png" alt=""></span>
                        <span class="menu-label">View Invoices</span>
                    </a>
                </article>
            </div>
        </section>

        <section data-accordion>
            <a href="#" data-control>
                <span><img src="<%=context%>/images/icn_reports.png" alt="Khata Book"></span>
                <span class="menu-label">Khata Book</span>
            </a>
            <div data-content>
                <article>
                    <a href="<%=context%>/customer/collectpayment.do">
                        <span><img src="<%=context%>/images/icn_payment.png" alt=""></span>
                        <span class="menu-label">Customer Payment</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/customer/khatabook.do">
                        <span><img src="<%=context%>/images/icn_balance.png" alt=""></span>
                        <span class="menu-label">Khata Book</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/supplier/form.do">
                        <span><img src="<%=context%>/images/icn_supplier.png" alt=""></span>
                        <span class="menu-label">Supplier Bill Entry</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/supplier/payment.do">
                        <span><img src="<%=context%>/images/icn_payment.png" alt=""></span>
                        <span class="menu-label">Supplier Payment</span>
                    </a>
                </article>
            </div>
        </section>

        <section data-accordion>
            <a href="#" data-control>
                <span><img src="<%=context%>/images/icn_item.png" alt="Items"></span>
                <span class="menu-label">Items</span>
            </a>
            <div data-content>
                <article>
                    <a href="<%=context%>/itemform.do">
                        <span><img src="<%=context%>/images/icn_add_item.png" alt=""></span>
                        <span class="menu-label">Add Items</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/viewitem.do">
                        <span><img src="<%=context%>/images/icn_list_invoice.png" alt=""></span>
                        <span class="menu-label">View Items</span>
                    </a>
                </article>
            </div>
        </section>

        <section data-accordion>
            <a href="#" data-control>
                <span><img src="<%=context%>/images/icn_customer.png" alt="Customer"></span>
                <span class="menu-label">Customer</span>
            </a>
            <div data-content>
                <article>
                    <a href="<%=context%>/customer/form.do">
                        <span><img src="<%=context%>/images/icn_add_cust.png" alt=""></span>
                        <span class="menu-label">Add Customer</span>
                    </a>
                </article>
                <article>
                    <a href="<%=context%>/customer/view.do">
                        <span><img src="<%=context%>/images/icn_list_cust.png" alt=""></span>
                        <span class="menu-label">View Customer</span>
                    </a>
                </article>
            </div>
        </section>

        <section data-accordion>
            <a href="<%=context%>/customer/tour.do" data-control>
                <span><img src="<%=context%>/images/icn_tour.png" alt="Tour"></span>
                <span class="menu-label">Tour</span>
            </a>
        </section>

        <section data-accordion>
            <a href="<%=context%>/logout.do" data-control>
                <span><img src="<%=context%>/images/icn_logout.png" alt="Log out"></span>
                <span class="menu-label">Log out</span>
            </a>
        </section>

    </div>
</div>
