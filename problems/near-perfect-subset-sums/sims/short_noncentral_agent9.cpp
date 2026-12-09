// Standalone exact sieve for the noncentral exact-summand-basis theorem.
// g++ -std=c++17 -O3 short_noncentral_agent9.cpp -o sieve && ./sieve
#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <cassert>
#include <iostream>
using namespace std;
using boost::multiprecision::cpp_int;
using I = long long;
using J = __int128_t;

// Legendre's formula; each summand is 0 or 1.
int vbin(int m,int r,int p) {
    int b=m-r,v=0;
    while(m) {m/=p;r/=p;b/=p;v+=m-r-b;}
    return v;
}
I tors(int m,int r,int q) {
    I a=1;
    for(int p=2;p<=q;p++) if(q%p==0) {
        while(q%p==0) q/=p;
        int v=vbin(m,r,p);
        while(v--) a*=p;
    }
    return a;
}
// Prefer a non-3 prime order in G[q], if one exists.
int minord(int m,int r,int q) {
    int p3=0;
    for(int p=2;p<=q;p++) if(q%p==0) {
        while(q%p==0) q/=p;
        if(vbin(m,r,p)) {if(p!=3)return p;p3=p;}
    }
    return p3;
}
bool first(int m,int r) {
    int q=m/(r+1),t=m%(r+1);
    cpp_int a=t+1,b=cpp_int(r+1)*tors(m,r,q);
    // Compare (t+1) C(m,r)/C(m,t) <= (r+1) T_q.
    // Each successive ratio is >=1, hence safe early rejection.
    for(int i=t+1;i<=r;i++) {a*=m-i+1;b*=i;if(a>b)return false;}
    return a<=b;
}
bool direct(int m,int r) {
    cpp_int a=1,b=1;
    for(int w=r+1;w<=m/2;w++) {
        a*=m-w+1;b*=w;
        I D=I(m)*(r+1-w)+I(w)*w;
        if(D<=0) break;
        I L=I(m)*(r+1)/D;
        if(3*(r+1)>m) L=min<I>(L,2);
        if(a>b*L) return false;
        I K=((a+b-1)/b).convert_to<I>();
        I n=K*w/m,t=K*w%m;
        if(J(K)*(K-1)*(w-r-1)<J(m)*n*(n-1)+J(2)*n*t) return false;
    }
    return true;
}
struct R {
    cpp_int a,b;
    R(cpp_int a=0,cpp_int b=1):a(a),b(b) {}
};
bool gt(R a,R b) {return a.a*b.b>b.a*a.b;}
R add(R a,R b) {return R(a.a*b.b+b.a*a.b,a.b*b.b);}
R sub(R a,R b) {return R(a.a*b.b-b.a*a.b,a.b*b.b);}

// Balanced colour split and order-sensitive singleton cap.
bool deficit(int m,int r) {
    int q=m/(r+1),t=m%(r+1),e=minord(m,r,q);
    if(t==r) return !e; // saturated: q is invertible
    if(!e) return false; // non-saturated: first inequality forces torsion
    int D=r/2+1,s=m/2,b=m-r;
    R alpha1,other;
    cpp_int nr=1,ns=1;
    for(int d=1;d<D;d++) {
        nr*=cpp_int(r-d+1)*(b-d+1);
        ns*=cpp_int(s-d+1)*(m-s-d+1);
        R a=R((D-d)*nr,ns);
        if(d==1) alpha1=a;
        else if(gt(a,other)) other=a;
    }
    R cap=R(cpp_int(e==3?3:2)*s*(m-s),cpp_int(m)*(m-1));
    R loss=other;
    if(gt(alpha1,other)) {
        R excess=sub(alpha1,other);
        loss=add(other,R(excess.a*cap.a,excess.b*cap.b));
    }
    R low=sub(R(D),loss),high=R(cpp_int(r-t)*(r+1+2*t),r+1);
    return !gt(low,high);
}
int powmod(int a,int e,int p) {
    I x=(a%p+p)%p,y=1;
    while(e) {if(e&1)y=y*x%p;x=x*x%p;e>>=1;}
    return y;
}
// Agent 59's conditional-moment obstruction, restricted to p>r.
bool satmoment(int m,int r) {
    int q=m/(r+1),t=m%(r+1);
    if(t!=r) return true;
    for(int j=1;j<r;j++) {
        int n=m-j;
        for(int p=2;p<=n;p++) if(n%p==0) {
            int v=0;
            while(n%p==0) {n/=p;v++;}
            if(p>r && powmod(-q,j,p)!=1) {
                if(v==1) return false;
                cpp_int a=1;
                // C(r+j-1,j-1); stop when the bound reaches p.
                for(int k=1;k<j;k++) {a=a*(r+k)/k;if(a>=p)break;}
                if(a<p) return false;
            }
        }
    }
    return true;
}
bool lastpair(int m,int r) {
    assert(m==245 && r==7 && vbin(m,r,2)>0);
    for(int x=0;x<13;x++)
        if((I(x)*x*x*x*x*x-5075LL*x*x*x*x+6149059LL*x*x-1494153585LL)%13==0)
            return true;
    return false;
}
int main() {
    // q<71; at most 3 distinct prime factors. T_q <= m^3 < 2^63.
    // The other machine-int products are bounded by m^O(1) with m<=4756;
    // K<=m(r+1) before conversion, and the balanced load comparison uses 128 bits.
    I c[6]={},sat=0,nonsat=0;
    for(int r=4;r<=67;r++)
        for(int m=2*r+2;m<71*r;m++) {
            ++c[0];if(!first(m,r))continue;
            ++c[1];if(!direct(m,r))continue;
            ++c[2];if(!deficit(m,r))continue;
            ++c[3];if(m%(r+1)==r)++sat;else++nonsat;
            if(!satmoment(m,r))continue;
            ++c[4];cout<<m<<" "<<r<<" "<<m/(r+1)<<" "<<m%(r+1)<<" "<<tors(m,r,m/(r+1))<<"\n";
            if(!lastpair(m,r))continue;
            ++c[5];
        }
    cout<<"counts ";for(auto x:c)cout<<x<<" ";
    cout<<"\nsat "<<sat<<" nonsat "<<nonsat<<"\n";
    assert(c[0]==156640&&c[1]==8459&&c[2]==3744&&c[3]==966&&c[4]==1&&c[5]==0);
    assert(sat==965&&nonsat==1);
}
