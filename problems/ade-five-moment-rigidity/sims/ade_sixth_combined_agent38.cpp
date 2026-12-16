#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <string>
using namespace std;
using I=int64_t;using W=__int128_t;using V=array<I,7>;using VW=array<W,7>;
struct R{V b;int rank;};struct Term{int type,k,z,p,n;};struct Pair{int a,b,p,n;};
I C[150][8],D[150][150]; V A[150]; vector<R> cache[150];vector<R>* small;
I nodes,skipped,window,tests,hits; int p,n,N,L;V target;
I patterns,range_reject,full_search,tot_small,tot_large,tot_visited,tot_skipped,tot_windows,tot_tests,tot_hits;
vector<int> ranks,residue;vector<VW> cols;vector<Term> terms;vector<vector<Pair>> by;
W readW(){string s;cin>>s;W x=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=10*x+s[i]-'0';}return neg?-x:x;}
I upper(int rem,int m,int j){return (rem/m)*C[m][j]+C[rem%m][j];}
void genSmall(int r,int minr,V v){small->push_back({v,r});for(int k=minr;r+k<=p;k++){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genSmall(r+k,k,w);}}
void genLarge(int r,int m,V v){
    int rem=n-r;
    I lo=target[6]+v[6]-p/7,hi=target[6]+v[6]+upper(rem,m,7);
    auto it=lower_bound(small->begin(),small->end(),lo,[](const R& a,I x){return a.b[6]<x;});
    if(it==small->end()||it->b[6]>hi){skipped+=D[m][rem];return;}
    for(int j=1;j<=6;j++)if(target[j]+v[j]>C[p][j+1]||target[j]+v[j]+upper(rem,m,j+1)<0){skipped+=D[m][rem];return;}
    nodes++;
    I center=target[6]+v[6];hi=center+rem/7;
    for(;it!=small->end()&&it->b[6]<=hi;it++){
        window++;int pp=p-it->rank,nn=rem;
        I z7=center-it->b[6];if(z7>pp/7||z7<-(nn/7))continue;
        tests++;bool ok=true;V d{};
        for(int j=6;j>=0;j--){I z=target[j]-it->b[j]+v[j];int k=j+1;
            for(int i=j+1;i<7;i++){z-=C[i+1][k]*d[i];} d[j]=z;
            if(z>pp/k||z<-(nn/k)){ok=false;break;}
            if(z>=0)pp-=int(z)*k;else nn+=int(z)*k;
        }
        if(ok){hits++;cerr<<"completion at residual ranks "<<it->rank<<" "<<r<<"\n";for(int j=0;j<7;j++)cerr<<d[j]<<' ';cerr<<'\n';}
    }
    for(int k=min(m,rem);k>=8;k--){V w=v;for(int j=0;j<7;j++)w[j]+=A[k][j];genLarge(r+k,k,w);}
}

I maxF[150][8]; // ceil(max F/r)
void searchA(int m,int p,int n,V t){
    ++nodes;assert(t[0]==p-n);
    for(int j=6;j>=1;j--)if(t[j]>upper(p,m,j+1)||t[j]<-upper(n,m,j+1)){++skipped;return;}
    for(int j=7;j>=2;j--){I f=(m-j+1)*t[j-2]-j*t[j-1];if(f>p*maxF[m][j]||f<-n*maxF[m][j]){++skipped;return;}}
    if(m==7){++tests;V d{};for(int j=6;j>=0;j--){I z=t[j];for(int i=j+1;i<7;i++)z-=C[i+1][j+1]*d[i];d[j]=z;if(z>p/(j+1)||z<-(n/(j+1)))return;if(z>=0)p-=int(z)*(j+1);else n+=int(z)*(j+1);}++hits;return;}
    // no common rank m components; coefficient in [-n/m,p/m].
    searchA(m-1,p,n,t);
    for(int sign:{1,-1}){V u=t;int q=sign>0?p:n;for(int k=1;k*m<=q;k++){for(int j=0;j<7;j++)u[j]-=sign*A[m][j];searchA(m-1,p-(sign>0?k*m:0),n-(sign<0?k*m:0),u);}}
}
struct NA{array<uint8_t,19> ts{};uint8_t rank=0,len=0;array<uint64_t,3> mask{};};
vector<vector<NA>> smallNA;I nsmall=0,nlarge=0,modpairs=0,disjoint=0,highsupport=0;
int K,loRank,hiRank;vector<int> order;
void generateSmall(int i0,int z,NA&a){
    ++nsmall;smallNA[z].push_back(a);
    for(int k=i0;k<(int)order.size();k++){int i=order[k],r=ranks[i];if(a.rank+r>K/2)break;auto old=a.mask[i/64];a.mask[i/64]|=uint64_t(1)<<(i%64);a.ts[a.len++]=i;a.rank+=r;generateSmall(k,(z+residue[i])%L,a);a.rank-=r;a.ts[--a.len]=0;a.mask[i/64]=old;}
}
// large max length 37, separate record
struct Large{array<uint8_t,38> ts{};int rank=0,len=0;array<uint64_t,3> mask{};};
void compareLarge(const NA&a,const Large&b){
    ++modpairs;if((a.mask[0]&b.mask[0])||(a.mask[1]&b.mask[1])||(a.mask[2]&b.mask[2]))return;
    if(a.rank==b.rank && !lexicographical_compare(a.ts.begin(),a.ts.begin()+a.len,b.ts.begin(),b.ts.begin()+b.len))return;
    ++disjoint;int supp=0;for(int j=0;j<3;j++)supp+=__builtin_popcountll(a.mask[j]|b.mask[j]);if(supp<=6)return;++highsupport;
    ++patterns;p=N-b.rank;n=N-a.rank;assert(p<=n);
    for(int j=6;j>=0;j--){W z=0;for(int i=0;i<a.len;i++)z+=cols[a.ts[i]][j];for(int i=0;i<b.len;i++)z-=cols[b.ts[i]][j];
        assert(z%L==0);z/=L;if(j==0)assert(z==p-n);if(z<-C[n][j+1]||z>C[p][j+1]){range_reject++;return;}target[j]=I(z);}
    full_search++;nodes=skipped=tests=hits=0;searchA(max(7,max(p,n)),p,n,target);tot_visited+=nodes;tot_skipped+=skipped;tot_tests+=tests;tot_hits+=hits;
    if(hits){cerr<<"NA collision candidates";for(int i=0;i<a.len;i++)cerr<<" "<<int(a.ts[i]);cerr<<" vs";for(int i=0;i<b.len;i++)cerr<<" "<<int(b.ts[i]);cerr<<endl;exit(1);}
}
void generateLarge(int i0,int z,Large&a){
    ++nlarge;
    if(a.rank>=loRank){int bound=min(a.rank,K-a.rank);for(auto&b:smallNA[z]){if(b.rank>bound)break;compareLarge(b,a);}}
    for(int k=i0;k<(int)order.size();k++){int i=order[k],r=ranks[i];if(a.rank+r>hiRank)break;auto old=a.mask[i/64];a.mask[i/64]|=uint64_t(1)<<(i%64);a.ts[a.len++]=i;a.rank+=r;generateLarge(k,(z+residue[i])%L,a);a.rank-=r;a.ts[--a.len]=0;a.mask[i/64]=old;}
}
void summary(){cout<<"smallNA "<<nsmall<<" largeNA "<<nlarge<<" modular_pairs "<<modpairs<<" disjoint "<<disjoint<<" support_ge7 "<<highsupport<<" range_reject "<<range_reject<<" full_search "<<full_search<<" small "<<tot_small<<" large "<<tot_large<<" visited "<<tot_visited<<" skipped "<<tot_skipped<<" windows "<<tot_windows<<" tests "<<tot_tests<<" hits "<<tot_hits<<endl;}
int main(int argc,char**argv){int types;cin>>N>>L>>types;assert(N==149&&L==1018710&&types==149);ranks.resize(types);residue.resize(types);cols.resize(types);for(int i=0;i<types;i++){cin>>ranks[i]>>residue[i];for(int j=0;j<7;j++)cols[i][j]=readW();assert(cols[i][0]==W(L)*ranks[i]);assert((cols[i][6]%L+L)%L==residue[i]);order.push_back(i);}
    sort(order.begin(),order.end(),[](int a,int b){return ranks[a]!=ranks[b]?ranks[a]<ranks[b]:a<b;});
    C[0][0]=1;for(int i=1;i<=N;i++){C[i][0]=1;for(int j=1;j<=7;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int r=1;r<=N;r++)for(int j=1;j<=7;j++)A[r][j-1]=C[r][j];for(int b=0;b<=N;b++)D[7][b]=1;for(int m=8;m<=N;m++)for(int b=0;b<=N;b++)D[m][b]=D[m-1][b]+(b>=m?D[m][b-m]:0);
    for(int m=7;m<=N;m++)for(int j=2;j<=7;j++)for(int r=1;r<=m;r++){I f=(m-j+1)*C[r][j-1]-j*C[r][j];maxF[m][j]=max(maxF[m][j],(f+r-1)/r);}
    K=stoi(argv[1]);loRank=stoi(argv[2]);hiRank=stoi(argv[3]);assert(K<=149&&0<=loRank&&loRank<=hiRank&&hiRank<=K);smallNA.resize(L);NA a;generateSmall(0,0,a);for(auto&v:smallNA)sort(v.begin(),v.end(),[](const NA&a,const NA&b){return a.rank<b.rank;});
    vector<I> dp(N+1);dp[0]=1;for(int r:ranks)for(int b=r;b<=N;b++)dp[b]+=dp[b-r];I sum=0;for(int b=0;b<=K/2;b++)sum+=dp[b];assert(sum==nsmall);
    cout<<"combined bound "<<K<<" larger rank interval "<<loRank<<" "<<hiRank<<endl;Large b;generateLarge(0,0,b);sum=0;for(int b=0;b<=hiRank;b++)sum+=dp[b];assert(sum==nlarge);summary();
}
