// Exact root-support connected component census, Agent74.
// Compile g++ -O3 -std=c++17; run with q=1..4, optional p cap.
// Counts are exact; q=5 permitted for experiments but not included in the certified table.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using U=unsigned long long;
using Mask=uint32_t;
using Big=__uint128_t;
string decimal(Big x){if(!x)return "0";string s;while(x){s.push_back('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
void addChecked(Big& x,Big y){if(~Big(0)-x<y){cerr<<"128-bit overflow\n";exit(2);}x+=y;}
void mulChecked(Big& x,Big y){if(y&&x>~Big(0)/y){cerr<<"128-bit overflow\n";exit(2);}x*=y;}
const int NMAX=20,GMAX=40;
int m,d,n,L;
vector<int> base,w;
array<int,NMAX> f,l;
array<Mask,GMAX> active;
array<Mask,NMAX> ep1,ep2;
array<int,GMAX> q;
array<int,NMAX> markerLabel,markerGap;
array<Mask,NMAX> predBase,pred;
array<Big,2*NMAX+1> hist;
U endpointsSeen,eligibleEndpoints,markerConfigs,rankDPs;
int bits(Mask x){return __builtin_popcount(x);}
int idbit(Mask x){return __builtin_ctz(x);}
U fact(int x){U z=1;for(int i=2;i<=x;i++)z*=i;return z;}
void accumulate(){
    ++markerConfigs;pred=predBase;
    // The unique assigned witness a=m+i must be smaller than b.
    // Every other active witness with later right endpoint must exceed b.
    for(int i=0;i<d;i++){
        int a=m+i,b=markerLabel[i],j=markerGap[i];
        pred[b]|=Mask(1)<<a;
        Mask v=active[j]&~(Mask(1)<<b);
        while(v){int c=idbit(v);v&=v-1;if(l[c]>l[a])pred[c]|=Mask(1)<<b;}
    }
    // Literal span capacities, translated to order constraints.
    for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(a!=b){
        int cnt=((f[a]<f[b]&&f[b]<l[a])?1:0)+((f[a]<l[b]&&l[b]<l[a])?1:0);
        for(int i=0;i<d;i++)if(markerLabel[i]==b&&(active[markerGap[i]]&(Mask(1)<<a)))++cnt;
        if(cnt>=2)pred[a]|=Mask(1)<<b;
    }
    for(int a=0;a<n;a++){Mask v=pred[a];while(v){int b=idbit(v);v&=v-1;if(pred[b]&(Mask(1)<<a))return;}}
    // Root-marker placements and all permutations inside gaps.
    Big factor=1;
    for(int j=0;j<L-1;j++)mulChecked(factor,fact(q[j]));
    Mask baseMask=(Mask(1)<<m)-1;
    for(int i=0;i<m;i++){
        U ways=0;for(int j=f[i];j<l[i];j++)if((active[j]&baseMask)==(Mask(1)<<i))ways+=1+q[j];
        assert(ways>0);mulChecked(factor,ways);
    }
    // Ascending rank DP. Every entry <= n!, which fits U for n<=20.
    const int S=1<<n,T=2*n+1;
    vector<U> dp(size_t(S)*T);dp[0]=1;++rankDPs;
    for(int s=0;s<S;s++){
        bool nonzero=false;for(int e=0;e<T;e++)if(dp[size_t(s)*T+e]){nonzero=true;break;}
        if(!nonzero)continue;
        for(int b=0;b<n;b++)if(!(s&(1<<b))&&!(pred[b]&~Mask(s))){
            int e0=bool(ep1[b]&s)+bool(ep2[b]&s),ns=s|(1<<b);
            for(int e=0;e+e0<T;e++)dp[size_t(ns)*T+e+e0]+=dp[size_t(s)*T+e];
        }
    }
    for(int e=0;e<T;e++){Big v=dp[size_t(S-1)*T+e];mulChecked(v,factor);addChecked(hist[e],v);}
}
void marks(int i){
    if(i==d){accumulate();return;}
    int a=m+i;
    for(int b=0;b<n;b++)if(f[b]<f[a]&&l[a]<l[b]){
        for(int j=f[a];j<l[a];j++){
            bool repeated=false;for(int h=0;h<i;h++)if(markerLabel[h]==b&&markerGap[h]==j)repeated=true;
            if(repeated)continue;
            markerLabel[i]=b;markerGap[i]=j;++q[j];marks(i+1);--q[j];
        }
    }
}
void process(){
    ++endpointsSeen;assert(int(w.size())==L);
    f.fill(-1);l.fill(-1);
    for(int j=0;j<L;j++){int a=w[j];if(f[a]<0)f[a]=j;else l[a]=j;}
    Mask covered=0;vector<Mask> supports(d,0);
    for(int a=m;a<n;a++){
        bool contained=false;for(int b=0;b<m;b++){
            if(f[b]<f[a]&&l[a]<l[b])contained=true;
            if(f[a]<l[b]&&f[b]<l[a]){covered|=Mask(1)<<b;supports[a-m]|=Mask(1)<<b;}
        }
        assert(contained);
    }
    assert(covered==(Mask(1)<<m)-1);
    Mask reachable=supports[0];for(int i=0;i<d;i++)for(auto S:supports)if(reachable&S)reachable|=S;
    assert(reachable==covered);++eligibleEndpoints;
    predBase.fill(0);ep1.fill(0);ep2.fill(0);active.fill(0);q.fill(0);
    for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(a!=b){
        if(f[a]<f[b]&&f[b]<l[a])ep1[b]|=Mask(1)<<a;
        if(f[a]<l[b]&&l[b]<l[a])ep2[b]|=Mask(1)<<a;
        if(f[a]<f[b]&&l[b]<l[a])predBase[a]|=Mask(1)<<b;
    }
    for(int j=0;j<L-1;j++)for(int a=0;a<n;a++)if(f[a]<=j&&j<l[a])active[j]|=Mask(1)<<a;
    marks(0);
}
struct Pair{int a,b;Mask support;};
vector<Pair> pairs;vector<int> chosen;
void emitGaps(int g);
void permuteGap(int g,Mask pending,Mask opened){
    if(!pending){emitGaps(g+1);return;}
    for(int p=0;p<2*d;p++)if(pending&(Mask(1)<<p)){
        int a=p/2;bool close=p%2;
        if(close&&!(opened&(Mask(1)<<a)))continue;
        // Equal gap-pair extras are indistinguishable; order their opens by ID.
        if(!close&&a>0&&chosen[a]==chosen[a-1]&&!(opened&(Mask(1)<<(a-1))))continue;
        w.push_back(m+a);permuteGap(g,pending^(Mask(1)<<p),opened|(close?0:Mask(1)<<a));w.pop_back();
    }
}
void emitGaps(int g){
    if(g==2*m-1){w.push_back(base[g]);process();w.pop_back();return;}
    w.push_back(base[g]);Mask pending=0,opened=0;
    for(int a=0;a<d;a++){
        auto p=pairs[chosen[a]];
        if(p.a<g)opened|=Mask(1)<<a;
        if(p.a==g)pending|=Mask(1)<<(2*a);
        if(p.b==g)pending|=Mask(1)<<(2*a+1);
    }
    permuteGap(g,pending,opened);w.pop_back();
}
void choosePairs(int i,int lo,Mask covered){
    if(bits(covered)+3*(d-i)<m)return;
    if(i==d){
        if(covered!=(Mask(1)<<m)-1)return;
        Mask reach=pairs[chosen[0]].support;
        for(int h=0;h<d;h++)for(int a:chosen)if(reach&pairs[a].support)reach|=pairs[a].support;
        if(reach!=covered)return;
        w.clear();emitGaps(0);return;
    }
    for(int a=lo;a<int(pairs.size());a++){chosen[i]=a;choosePairs(i+1,a,covered|pairs[a].support);}
}
void buildPairs(){
    vector<Mask> masks(2*m-1);Mask cur=0;
    for(int j=0;j<2*m-1;j++){cur^=Mask(1)<<base[j];masks[j]=cur;}
    pairs.clear();
    for(int a=0;a<2*m-1;a++){
        Mask u=0;
        for(int b=a;b<2*m-1;b++){u|=masks[b];if(!(masks[a]&masks[b]))break;pairs.push_back({a,b,u});}
    }
    chosen.resize(d);choosePairs(0,0,0);
}
void baseword(){
    base.clear();base.push_back(0);
    for(int i=1;i<m;i++){base.push_back(i);base.push_back(i-1);}
    base.push_back(m-1);assert(int(base.size())==2*m);
}
int main(int argc,char**argv){
    d=argc>1?atoi(argv[1]):2;int mmax=argc>2?atoi(argv[2]):2*d+1;
    assert(d>=1&&d<=5&&mmax>=1&&mmax<=2*d+1&&mmax+d<=NMAX&&2*(mmax+d)<=GMAX);
    for(m=1;m<=mmax;m++){
        n=m+d;L=2*n;hist.fill(0);endpointsSeen=eligibleEndpoints=markerConfigs=rankDPs=0;
        baseword();buildPairs();Big total=0;for(auto v:hist)addChecked(total,v);
        cout<<"d="<<d<<" m="<<m<<" denom="<<fact(n)<<" total="<<decimal(total)<<" hist=";
        for(int e=0;e<=2*n;e++)cout<<(e?",":"")<<decimal(hist[e]);
        cout<<" endpoints="<<endpointsSeen<<" eligible="<<eligibleEndpoints<<" marker="<<markerConfigs<<" rankDP="<<rankDPs<<endl;
    }
}
