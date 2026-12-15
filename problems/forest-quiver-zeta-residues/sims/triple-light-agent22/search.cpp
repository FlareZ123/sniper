// Exhaustive signed connector search. Two reflected rectangles cover d=11.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
using U=uint64_t;
using K=array<U,3>;
K mod,neg,logt[2420],g[180][4][2];
U pw[21];
inline K add(K a,const K& b){for(int i=0;i<3;i++){a[i]+=b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline K sub(K a,const K& b){for(int i=0;i<3;i++){a[i]+=mod[i]-b[i];if(a[i]>=mod[i])a[i]-=mod[i];}return a;}
inline U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
inline U hashkey(const K& a){return mix(a[0]+0x9e3779b97f4a7c15ULL)^mix(a[1]+0x846ca68bULL)^mix(a[2]+0x71e429b3ULL);}
bool allowed(int j,int s){return j==0?s==0:j==3?s==1:true;}
U countlists(int n,int a,int b){
    U z[4]={};z[a]=1;
    while(n--){U sum=0;for(int j=a;j<=b;j++){sum+=z[j];z[j]+=(j==0||j==3?1:2)*sum;}}
    U total=0;for(int j=a;j<=b;j++)total+=z[j];return total;
}
// Each emitted prefix is one unique complete list with the remaining positions skipped.
template<class F> void enumerate(int start,int end,int first,int jmin,int jmax,K k,U code,F& visit){
    visit(k,code);
    for(int c=start;c<=end;c++)for(int j=jmin;j<=jmax;j++)for(int s=0;s<2;s++)if(allowed(j,s))
        enumerate(c+1,end,first,j,jmax,add(k,g[c][j][s]),code+pw[c-first]*(1+2*j+s),visit);
}
K decode(U code,int first,int last,int lo,int hi){
    K ans{};int prev=lo;
    for(int c=first;c<=last;c++){int v=code%9;code/=9;if(v){
        int j=(v-1)/2,s=(v-1)%2;
        assert(j>=prev&&j<=hi&&allowed(j,s));prev=j;ans=add(ans,g[c][j][s]);
    }}
    assert(code==0);return ans;
}
struct Record{U h,code;};
int main(int argc,char**argv){
    assert(argc==4);
    int d=atoi(argv[1]),m=atoi(argv[2]),q=atoi(argv[3]),N=3*d-1;
    assert(d>=1&&d<=12&&m>=0&&m<=N&&q>=0&&q<=3&&m<=20&&N-m<=20);
    for(U& v:mod)cin>>v;for(U& v:neg)cin>>v;
    for(int t=0;t<2420;t++){long long x,y,z;cin>>x>>y>>z;if(t==0||t==1210){assert(x==-1&&y==-1&&z==-1);continue;}
        assert(x>=0&&y>=0&&z>=0&&(U)x<mod[0]&&(U)y<mod[1]&&(U)z<mod[2]);logt[t]={(U)x,(U)y,(U)z};}
    assert(cin);assert(add(neg,neg)==K{}&&neg!=K{});
    pw[0]=1;for(int i=1;i<=20;i++)pw[i]=9*pw[i-1];
    for(int c=1;c<=N;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s)){
        int t=(1089*(1-s)+(847+d)*j-c)%2420;if(t<0)t+=2420;
        assert(t!=0&&t!=1210);g[c][j][s]=s?add(logt[t],neg):logt[t];
    }
    for(int c=1;c<=N;c++)for(int j=0;j<=3;j++)for(int s=0;s<2;s++)if(allowed(j,s))assert(add(g[c][j][s],g[3*d-c][3-j][1-s])==K{});
    U nl=countlists(m,0,q),nr=countlists(N-m,q,3);
    if(d==11&&m==17&&q==0)assert(nl==131072&&nr==516970252);
    if(d==11&&m==16&&q==1)assert(nl==86027906&&nr==918395584);
    cerr<<"d="<<d<<" m="<<m<<" q="<<q<<" expected left="<<nl<<" right="<<nr<<endl;
    // Bloom filter is only a negative prefilter. Every equal 64-bit hash is replayed
    // using the exact three coordinates and full base-9 code, never trusted as equality.
    U bits=1<<20;while(bits<16*nl)bits*=2;vector<U> bloom(bits/64,0);
    auto setbit=[&](U x){x&=bits-1;bloom[x>>6]|=1ULL<<(x&63);};
    auto hasbit=[&](U x){x&=bits-1;return (bloom[x>>6]>>(x&63))&1ULL;};
    vector<Record> table;table.reserve(nl);
    auto store=[&](const K& k,U code){U h=hashkey(k);table.push_back({h,code});setbit(h);setbit(mix(h+0x9e3779b97f4a7c15ULL));};
    enumerate(1,m,1,0,q,K{},0,store);assert(table.size()==nl);
    sort(table.begin(),table.end(),[](Record a,Record b){return a.h<b.h;});
    cerr<<"stored "<<table.size()<<endl;
    U visits=0,hashhits=0,exact=0;
    auto query=[&](const K& k,U code){++visits;K target=sub(neg,k);U h=hashkey(target);
        if(!hasbit(h)||!hasbit(mix(h+0x9e3779b97f4a7c15ULL)))return;
        auto it=lower_bound(table.begin(),table.end(),h,[](Record a,U b){return a.h<b;});
        for(;it!=table.end()&&it->h==h;++it){++hashhits;
            if(decode(it->code,1,m,0,q)==target){++exact;cerr<<"EXACT candidate "<<it->code<<" "<<code<<endl;}
        }
    };
    enumerate(m+1,N,m+1,q,3,K{},0,query);
    assert(visits==nr);cout<<"d="<<d<<" rectangle=("<<m<<","<<q<<") left="<<nl<<" right="<<visits<<" hashhits="<<hashhits<<" exact="<<exact<<endl;
    return exact?1:0;
}
