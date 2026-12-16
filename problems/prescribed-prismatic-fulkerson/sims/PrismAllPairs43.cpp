#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <numeric>
#include <vector>
#include <map>
#include <chrono>
#include <cstdlib>
using namespace std;
using u64=uint64_t; using u32=uint32_t;
struct Match {array<int,16> mate;};
int k,m; u32 Rmask,allmask; u64 allpairs;
vector<Match> matches;
vector<u32> rare;
vector<int> reps;
int root(int *p,int a){while(a!=p[a]){a=p[a]=p[p[a]];}return a;}
void join(int*p,int a,int b){p[root(p,a)]=root(p,b);}
int pop(u32 a){return __builtin_popcount(a);}
int low(u32 a){return __builtin_ctz(a);}
void generate(int k){
    vector<int> p(k-1);iota(p.begin(),p.end(),1);
    do {for(int s=0;s<(1<<(k-1));++s){Match M;M.mate.fill(-1);int last=1;
        for(int i=0;i<k-1;i++){int ent=2*p[i]+((s>>i)&1);M.mate[ent]=last;M.mate[last]=ent;last=ent^1;}
        M.mate[last]=0;M.mate[0]=last;matches.push_back(M);
    }}while(next_permutation(p.begin(),p.end()));
    for(int id=0;id<(int)matches.size();id++){auto &a=matches[id].mate;bool canon=true;
        for(int r=0;r<k&&canon;r++)for(int rev=0;rev<2&&canon;rev++){array<int,16>b;b.fill(-1);auto f=[&](int i){return (rev?2*r+1-i+4*k:2*r+i)%(2*k);};
            for(int i=0;i<2*k;i++)b[f(i)]=f(a[i]);
            if(b<a)canon=false;
        } if(canon)reps.push_back(id);
    }
    for(int s=0;s<(1<<m);s++)if(pop(s)<=m/3)rare.push_back(s);
    sort(rare.begin(),rare.end(),[](u32 a,u32 b){return pop(a)!=pop(b)?pop(a)<pop(b):a<b;});
}
void word(const Match &a,const Match &b,int*w,u32*A){
    int label[2][16];for(int c=0;c<2;c++){auto &mat=(c?b:a).mate;int j=c*k;for(int i=0;i<m;i++)if(i<mat[i])label[c][i]=label[c][mat[i]]=j++;assert(j==(c+1)*k);}
    for(int i=0;i<k;i++){w[4*i]=label[0][2*i];w[4*i+1]=label[0][2*i+1];w[4*i+2]=label[1][2*i];w[4*i+3]=label[1][2*i+1];}
    int l[16],r[16];fill(l,l+m,-1);fill(A,A+m,0);
    for(int i=0;i<2*m;i++){int j=w[i];if(l[j]<0)l[j]=i;else r[j]=i;}
    for(int i=0;i<m;i++)for(int j=0;j<i;j++)if((l[i]<l[j]&&l[j]<r[i]&&r[i]<r[j])||(l[j]<l[i]&&l[i]<r[j]&&r[j]<r[i])){A[i]|=1u<<j;A[j]|=1u<<i;}
}
u64 missing(const int*w,const u32*A,int*minrare=nullptr){
    u32 O=0;for(int i=0;i<m;i++)if(pop(A[i])&1)O|=1u<<i;
    u64 miss=allpairs;
    if(minrare)fill(minrare,minrare+k*k,-1);
    for(u32 s:rare){if(!miss)break;u32 d=0,x=s;while(x){int h=low(x);x&=x-1;d^=A[h];}u32 delta=s&(O^d);
        if(pop(delta&Rmask)>1||pop(delta&~Rmask)>1)continue;
        u64 test=0;
        for(u64 z=miss;z;z&=z-1){int h=__builtin_ctzll(z);int a=h/k,b=k+h%k;u32 T=(1u<<a)|(1u<<b);if((T&s)==delta)test|=1ull<<h;}
        if(!test)continue;
        int p0[16],p1[16],seq[32],N=0;for(int i=0;i<m;i++)p0[i]=p1[i]=i;
        for(int i=0;i<2*m;i++)if(!(s>>w[i]&1))seq[N++]=w[i];
        assert(N>0&&N%2==0);
        for(int i=0;i<N;i+=2){join(p0,seq[i],seq[i+1]);join(p1,seq[i+1],seq[(i+2)%N]);}
        u32 sig[16]={},sy=0;
        for(int i=0;i<m;i++)if(!(s>>i&1)){sig[i]=(1u<<root(p0,i))|(1u<<(m+root(p1,i)));if(d>>i&1)sy^=sig[i];}
        for(u64 z=test;z;z&=z-1){int h=__builtin_ctzll(z);int a=h/k,b=k+h%k;if((sig[a]^sig[b])==sy){miss^=1ull<<h;if(minrare)minrare[h]=pop(s);}}
    }
    return miss;
}
// Independent enumeration of unlabelled partitions into <=3 classes.
void literal_minrare(const u32*A,int*out){
    fill(out,out+k*k,-1);vector<u32> xo(1<<m);for(u32 s=1;s<=allmask;s++)xo[s]=xo[s&(s-1)]^A[low(s)];
    auto odd=[&](u32 s){return xo[s]&s;};u32 O=odd(allmask);
    for(u32 X=1;X<=allmask;X+=2){u32 U=allmask^X;if(!U)continue;u32 first=U&-U;
        for(u32 Y=U;Y;Y=(Y-1)&U){if(!(Y&first))continue;u32 Z=U^Y,T=O^odd(X)^odd(Y)^odd(Z);
            if(pop(T&Rmask)!=1||pop(T&~Rmask)!=1)continue;
            int a=low(T&Rmask),b=low(T&~Rmask)-k,j=a*k+b;int v=min({pop(X),pop(Y),pop(Z)});if(out[j]<0||v<out[j])out[j]=v;
        }
    }
}
void validate(const u32*A,const int*mins){int want[64];literal_minrare(A,want);for(int i=0;i<k*k;i++)assert(want[i]==mins[i]);}
bool prime(const u32*A){for(u32 s=1;s<allmask;s+=2){u32 t=allmask^s;if(pop(s)<2||pop(t)<2)continue;u32 a=0;bool rank2=false;for(u32 z=s;z;z&=z-1){u32 b=A[low(z)]&t;if(!b)continue;if(a&&a!=b){rank2=true;break;}a=b;}if(!rank2)return false;}return true;}
// Reconstruct original odd orders by assigning one label to each spoke of the RRBB S cycle.
vector<int> order(const int*w,const Match &M,int layer,int twist){
    int start=-1;for(int i=0;i<m;i++)if(w[4*(i/2)+2*layer+i%2]==twist){start=i;break;}assert(start>=0&&M.mate[start]>=0);
    auto label=[&](int i){if(!layer)return i+1;return ((i+1)%m)+1;};
    vector<int> q{0};int u=start;
    while(true){q.push_back(label(u));u^=1;q.push_back(label(u));u=M.mate[u];if(u==start)break;}
    assert((int)q.size()==m+1);return q;
}
vector<int> normalized(const int*w,const Match&a,const Match&b,int pa,int qb){auto r=order(w,a,0,pa),s=order(w,b,1,qb);int p[17];for(int i=0;i<=m;i++)p[r[i]]=i;for(int&i:s)i=p[i];return s;}
bool irreducible(const vector<int>&s){int n=s.size();for(int l=2;l<=n-2;l++)for(int i=0;i<n;i++){u32 mask=0;for(int j=0;j<l;j++)mask|=1u<<((i+j)%n);for(int a=0;a<n;a++){u32 b=0;for(int j=0;j<l;j++)b|=1u<<s[(a+j)%n];if(mask==b)return false;}}return true;}
int main(int argc,char**argv){k=argc>1?atoi(argv[1]):5;m=2*k;assert(2<=k&&k<=8);Rmask=(1u<<k)-1;allmask=(1u<<m)-1;allpairs=k*k==64?~0ull:(1ull<<(k*k))-1;generate(k);fprintf(stderr,"k=%d matchings=%zu reps=%zu rare=%zu\n",k,matches.size(),reps.size(),rare.size());long long cases=0,badgraphs=0,badpairs=0,primegraphs=0,primepairs=0,irrpairs=0,twinpairs=0;map<int,long long> hist,twindeg;int w[32];u32 A[16];int mins[64];auto start=chrono::steady_clock::now();
    int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):reps.size();assert(0<=begin&&begin<=end&&end<=(int)reps.size());
    for(int ri=begin;ri<end;ri++){int id=reps[ri];for(int j=0;j<(int)matches.size();j++){word(matches[id],matches[j],w,A);u64 bad=missing(w,A,mins);if(getenv("ORACLE")&&(k<=4||bad||((ri*73856093ull+j*19349663ull)%1000003==0)))validate(A,mins);cases++;for(int h=0;h<k*k;h++)hist[mins[h]]++;if(!bad)continue;badgraphs++;badpairs+=__builtin_popcountll(bad);bool pr=prime(A);if(pr){primegraphs++;primepairs+=__builtin_popcountll(bad);}
        for(u64 z=bad;z;z&=z-1){int h=__builtin_ctzll(z),p=h/k,q=k+h%k;auto blue=normalized(w,matches[id],matches[j],p,q);bool irr=irreducible(blue);if(irr)irrpairs++;if(A[p]==A[q]){twinpairs++;twindeg[pop(A[p])]++;}if(pr||irr||getenv("ALL_NEG")){printf("NEG prime=%d irreducible=%d redid=%d blueid=%d marks=%d,%d word=",pr,irr,id,j,p,q);for(int i=0;i<2*m;i++)printf("%d,",w[i]);printf(" blue=");for(int a:blue)printf("%d,",a);puts("");fflush(stdout);}}
    }if(ri%50==0)fprintf(stderr,"ri=%d cases=%lld badgraphs=%lld primepairs=%lld irr=%lld seconds=%.3f\n",ri,cases,badgraphs,primepairs,irrpairs,chrono::duration<double>(chrono::steady_clock::now()-start).count());}
    printf("TOTAL k=%d rep_range=%d:%d cases=%lld badgraphs=%lld badpairs=%lld primegraphs=%lld primepairs=%lld irreduciblepairs=%lld twinpairs=%lld\n",k,begin,end,cases,badgraphs,badpairs,primegraphs,primepairs,irrpairs,twinpairs);for(auto[h,c]:hist)printf("minrare=%d pairs=%lld\n",h,c);for(auto[d,c]:twindeg)printf("twin_degree=%d pairs=%lld\n",d,c);
}
