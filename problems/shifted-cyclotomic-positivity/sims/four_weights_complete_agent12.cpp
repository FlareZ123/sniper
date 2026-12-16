#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using ll=long long;
bool regular(const array<int,4>&w,int C,const vector<vector<int>>&divs){
    for(int x:w)for(int d:divs[x]){
        int a=0,b=0;for(int z:w){a+=z%d==0;b+=(C-z)%d==0;}
        if(a>b)return false;
    }
    return true;
}
ll mincoeff(const array<int,4>&w,int C){
    int deg=4*C-2*accumulate(w.begin(),w.end(),0);
    vector<ll> p(deg+1);p[0]=1;
    for(int x:w)for(int i=x;i<=deg;++i)p[i]+=p[i-x];
    for(int x:w){int d=C-x;for(int i=deg;i>=d;--i)p[i]-=p[i-d];}
    for(int i=0;i<=deg;++i)assert(p[i]==p[deg-i]);
    return *min_element(p.begin(),p.end());
}
int main(int argc,char**argv){
    int lim=argc>1?atoi(argv[1]):5000;
    assert(100<=lim&&lim<=20000); // coefficient magnitude bounded by 16*(4*lim+1)^3, safely int64
    vector<vector<int>> divs(lim+1);for(int d=1;d<=lim;d++)for(int x=d;x<=lim;x+=d)divs[x].push_back(d);
    map<pair<char,char>,ll> count;ll unit=0,nonunit=0,candidate=0;ll least=1LL<<60;
    for(int g=2;g*6<lim;g++)for(int A=2;g*A*A<lim;A++)for(int B=A+1;g*A*B<lim;B++){
        if(gcd(A,B)!=1)continue;
        int a=g*A,b=g*B,L=g*A*B;
        vector<bool> sem(A*B+1);sem[0]=true;
        for(int i=0;i<=A*B;i++)if(sem[i]){if(i+A<=A*B)sem[i+A]=true;if(i+B<=A*B)sem[i+B]=true;}
        for(int c=1;c<=min(lim-L,L-2*(a+b)-1);c++){
            if(gcd(c,g)!=1)continue;
            int C=L+c,D=C-a,E=C-b;
            for(int h=a+b+c;2*h<C;h+=g){
                int N=C-h;assert(N%g==0&&N/g<A*B);
                if(sem[N/g])continue;
                if(L%h&&N%h&&D%h&&E%h)continue;
                if(L%c&&N%c&&D%c&&E%c)continue;
                ++candidate;array<int,4>w{c,a,b,h};if(!regular(w,C,divs))continue;
                assert(L%h!=0);assert(sem[(h-c)/g]);
                char hc=N%h==0?'N':D%h==0?'D':'E';
                char cc=L%c==0?'L':N%c==0?'N':D%c==0?'D':'E';
                ++count[{hc,cc}];(c==1?unit:nonunit)++;
                ll x=mincoeff(w,C);if(x<0){cerr<<"NEG "<<c<<" "<<a<<" "<<b<<" "<<h<<" C="<<C<<" min="<<x<<"\n";return 1;}least=min(least,x);
            }
        }
    }
    cout<<"C <= "<<lim<<", singleton-divisible gap candidates "<<candidate<<", regular deficient-pair systems "<<unit+nonunit<<", unit "<<unit<<", nonunit "<<nonunit<<", min coefficient "<<least<<"\n";
    for(auto [k,v]:count)cout<<k.first<<"/"<<k.second<<": "<<v<<"\n";
}
