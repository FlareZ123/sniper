// Exact bounded higher-quotient singleton obstruction. C++17 + Boost.
// g++ -O3 -std=c++17 semiprime_higher11.cpp -o check && ./check
#include <boost/multiprecision/cpp_int.hpp>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using boost::multiprecision::cpp_int;
using I = long long;

int mod(I a, int d) { int r=a%d; return r<0?r+d:r; }
int modbig(const cpp_int& a, int d) {
    int r=(a%d).convert_to<int>(); return r<0?r+d:r;
}
I tri(I a) { return a*(a+1)/2; }
I Wsum(int e, int k) { I m=k/e; return m*(k+1)-e*tri(m); }
I endpoint(int d, int e, int k, int X, int y) {
    I w=0;
    for(int s=X;s<=k;s+=d) w+=(y==0?(k-s)/e:s/e);
    return w;
}
I Ppoint(int d, int u, int X, int y) {
    I z=0;
    for(int i=1;i<=u;++i) z+=mod(X-I(i)*y,d)<=u-i;
    return z;
}
I Wpoint(int d, int e, int k, int X, int y) {
    I z=0;
    for(int i=e;i<=k;i+=e) {
        int h=mod(X-I(i)*y,d);
        if(h<=k-i) z+=(k-i-h)/d+1;
    }
    return z;
}
// Literal forced-subset DP for the one surviving off-axis profile.
cpp_int forced35(int z) {
    array<array<cpp_int,35>,15> a{};
    a[0][0]=1;
    for(int w=0;w<35;++w) if(w!=0&&w!=15&&w!=z)
        for(int t=14;t>0;--t)
            for(int s=0;s<35;++s) a[t][(s+w)%35]+=a[t-1][s];
    return a[14][mod(25-z,35)];
}
int main() {
    constexpr int elim=173, ratio=15, maxd=elim*ratio;
    vector<bool> prime(maxd+1,true);
    prime[0]=prime[1]=false;
    for(int p=2;p*p<=maxd;++p) if(prime[p])
        for(int j=p*p;j<=maxd;j+=p) prime[j]=false;
    I pairs=0,sizes=0,modpass=0,targetcount=0,endpointpass=0,offaxis=0;
    array<I,4> passes{};
    for(int e=5;e<elim;++e) if(prime[e]) {
        vector<cpp_int> bin(e-1); bin[0]=1;
        for(int j=1;j<=e-2;++j) bin[j]=bin[j-1]*(e-1-j)/j;
        for(int d=e+1;d<ratio*e;++d) if(prime[d]) {
            ++pairs;
            int kmax=(d*e-3)/2;
            for(int l=2;d*l<=kmax;++l) {
                cpp_int sign=(l%2?-1:1);
                cpp_int aa=sign*bin[l]-(l+1),bb=sign*bin[l-1]+l;
                assert(aa%e==0&&bb%e==0);
                cpp_int A=aa/e,B=bb/e;
                int am=modbig(A,d),bm=modbig(B,d);
                // No prior residue exclusions: every r is covered.
                for(int r=0;r<d&&l*d+r<=kmax;++r) {
                    ++sizes;
                    int k=l*d+r,t=d-2-r;
                    I ps=tri(r),qs=t>=0?tri(t):0,ws=Wsum(e,k);
                    if(mod(I(am)*ps+I(bm)*qs+ws,d)) continue;
                    ++modpass;
                    cpp_int total=A*ps+B*qs+ws;
                    assert(total%d==0);
                    cpp_int C=total/d;
                    for(int X=0;X<d;++X) {
                        ++targetcount;
                        int Xq=d-1-X;
                        I p0=X<=r?r-X:0,p1=X<=r?X:0;
                        I q0=Xq<=t?t-Xq:0,q1=Xq<=t?Xq:0;
                        if(A*p0+B*q0+endpoint(d,e,k,X,0)!=C) continue;
                        ++passes[0];
                        if(A*p1+B*q1+endpoint(d,e,k,X,1)!=C) continue;
                        ++endpointpass;
                        auto val=[&](int y)->cpp_int {
                            return A*Ppoint(d,r,X,y)+B*Ppoint(d,t,Xq,y)+Wpoint(d,e,k,X,y);
                        };
                        bool ok=true;
                        for(int j=0;j<3;++j) {
                            int y=j==0?2:(j==1?d-1:3);
                            if(val(y)!=C) { ok=false;break; }
                            ++passes[j+1];
                        }
                        if(!ok) continue;
                        for(int y=4;y<d-1;++y)
                            if(val(y)!=C) { ok=false;break; }
                        if(ok) {
                            ++offaxis;
                            cout<<"off-axis survivor "<<d<<' '<<e<<' '<<k<<' '<<X<<'\n';
                            assert(d==7&&e==5&&k==15&&X==4);
                            assert(forced35(1)==13469586&&forced35(5)==13469594);
                        }
                    }
                }
            }
        }
    }
    cout<<"pairs="<<pairs<<" sizes="<<sizes<<" modular="<<modpass
        <<" targets="<<targetcount<<" y0="<<passes[0]<<" y01="<<endpointpass
        <<" y012="<<passes[1]<<" y012m1="<<passes[2]<<" y012m13="<<passes[3]
        <<" offaxis="<<offaxis<<" literal survivors=0\n";
    assert(pairs==6202&&sizes==300657394&&modpass==315795&&targetcount==300282757);
    assert(passes[0]==1517&&endpointpass==16&&passes[1]==4&&passes[2]==4&&passes[3]==4&&offaxis==1);
}
