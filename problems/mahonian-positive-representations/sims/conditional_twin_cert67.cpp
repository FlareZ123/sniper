// Exact literal score certificates for A67's two new narrow laws.
// g++ -O3 -std=c++17 conditional_twin_cert67.cpp -o /tmp/cert67 && /tmp/cert67
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
constexpr int FAC[]={1,1,2,6,24,120,720,5040,40320,362880};
constexpr int OFF[]={0,0,4,20,116};
constexpr int PIV[]={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
const string BASE="ededccbeebabceedcdcdccdbcbbcccadab";
const array<string,2> NEW={"cdbcddabdac9dddcdccbcdbbbbcdcccdab","dcccccaceac9cdecccdbccbabbccdcccbc"};
const array<vector<int>,2> CERT={vector<int>{9,30,61,74,85,94,101,160,352,544,736},vector<int>{7,25,41,73,77,89,101,160,185,249,281,352,473,544,736}};
int val(char c){return (c>='a'?c-'a'+10:c-'0')-12;}
int mak(const vector<int>&w){int m=0,n=w.size();for(int i=0;i<n-1;i++)if(w[i]>w[i+1]){m++;for(int j=0;j<i;j++)m+=w[j]<w[i+1];for(int j=i+2;j<n;j++)m+=w[j]<w[i];}return m;}
int typ(int a,int b,int c){int r=(a>b)+(a>c),s=(b>a)+(b>c);return 2*r+s-(s>r);}
array<int,50> ft(const vector<int>&w){array<int,50> f{};int n=w.size();auto add=[&](int o,int i,int j,int k){f[o+typ(w[i],w[j],w[k])]++;};add(0,0,1,2);add(6,n-3,n-2,n-1);for(int j=1;j<n-3;j++)add(12,j,j+1,j+2);for(int j=1;j<n-1;j++)add(18,0,j,n-1);for(int j=2;j<n;j++){add(24,0,1,j);add(30,0,j-1,j);}for(int j=0;j<n-2;j++){add(36,j,n-2,n-1);add(42,j,j+1,n-1);}f[48+(w[0]>w.back())]=1;return f;}
int corr(const array<int,50>&f,const string&x){assert(x.size()==34);int z=0;for(int i=0;i<34;i++)z+=f[PIV[i]]*val(x[i]);return z;}
int reflect(const vector<int>&w){int m=w.size()-1,t=0,a=1,c=1;for(int i=0;i<m;i++){t+=w[i]<w.back();a+=w[i]<w.front();c+=w[i]<w[m-1];}return (t<a?2*t-a+1:0)-(t>=c?2*t-m-c:0);}
struct Tup{vector<int> ix;int flags;};
vector<int> hist(int n){vector<int>h{1};for(int i=1;i<=n;i++){vector<int>t(h.size()+i-1);for(int j=0;j<(int)h.size();j++)for(int k=0;k<i;k++)t[j+k]+=h[j];h=t;}return h;}
void minsep(){
 const array<vector<pair<string,int>>,2> D={vector<pair<string,int>>{{"1432",1},{"32451",1},{"32541",-1}},vector<pair<string,int>>{{"2143",2},{"31254",-1},{"31524",-1},{"32514",1},{"41235",1}}};
 for(int j=0;j<2;j++){array<int,116> v{};int y=0;for(auto [word,c]:D[j]){vector<int>w;for(char x:word)w.push_back(x-'0');int n=w.size();y+=c*(mak(w)+corr(ft(w),NEW[j]));
 for(int k=1;k<=3;k++)for(int mask=0;mask<(1<<n);mask++)if(__builtin_popcount((unsigned)mask)==k){vector<int>ix;for(int i=0;i<n;i++)if(mask>>i&1)ix.push_back(i);int f=0,r=0;for(int i=0;i<k-1;i++){if(ix[i+1]==ix[i]+1)f|=1<<i;for(int l=i+1;l<k;l++)r+=(w[ix[i]]>w[ix[l]])*FAC[k-i-1];}if(ix.front()==0)f|=1<<(k-1);if(ix.back()==n-1)f|=1<<k;int p=OFF[k]+(r<<(k+1));for(int s=f;;s=(s-1)&f){v[p+s]+=c;if(!s)break;}}}
 assert(y==-1&&*min_element(v.begin(),v.end())>=0);assert(count_if(v.begin(),v.end(),[](int x){return x!=0;})==(j?57:39));cout<<"minimum separator "<<j<<" PASS"<<endl;}
}
int main(){minsep();array<array<int,2>,884>C{};for(int j=0;j<2;j++)for(int i:CERT[j]){assert(i>=0&&i<884);C[i][j]++;}long long moments[3][2]{};long long checks=0;
for(int n=4;n<=9;n++){int max=n*(n-1)/2;vector<Tup> tuples[5];for(int k=1;k<=4;k++)for(int mask=0;mask<(1<<n);mask++)if(__builtin_popcount((unsigned)mask)==k){vector<int>ix;for(int j=0;j<n;j++)if(mask>>j&1)ix.push_back(j);int f=0;for(int j=0;j<k-1;j++)if(ix[j+1]==ix[j]+1)f|=1<<j;if(ix.front()==0)f|=1<<(k-1);if(ix.back()==n-1)f|=1<<k;tuples[k].push_back({ix,f});}
vector<int>w(n);iota(w.begin(),w.end(),1);vector<int> hs[2];for(auto&h:hs)h.resize(max+1);long long sumsq[2]{};int count=0;do{
    auto f=ft(w);int M=mak(w),u=M+corr(f,BASE)+reflect(w);auto wr=w;reverse(wr.begin(),wr.end());int ur=max-mak(wr)-corr(ft(wr),BASE)-reflect(wr);
    array<int,2> F{M+corr(f,NEW[0]),M+corr(f,NEW[1])},R{};assert(F[0]==u&&F[1]==ur);
    for(int k=1;k<=4;k++)for(auto&t:tuples[k]){int r=0;for(int i=0;i<k-1;i++){int b=0;for(int j=i+1;j<k;j++)b+=w[t.ix[i]]>w[t.ix[j]];r+=b*FAC[k-i-1];}int p=OFF[k]+(r<<(k+1));for(int s=t.flags;;s=(s-1)&t.flags){for(int j=0;j<2;j++)R[j]+=C[p+s][j];if(!s)break;}}
    assert(R==F);for(int j=0;j<2;j++){assert(F[j]>=0&&F[j]<=max);hs[j][F[j]]++;sumsq[j]+=1LL*(F[j]-M)*(F[j]-M);}count++;checks+=2;
}while(next_permutation(w.begin(),w.end()));assert(count==FAC[n]);for(auto&h:hs)assert(h==hist(n));if(n>=7)for(int j=0;j<2;j++){assert(720*sumsq[j]%count==0);moments[n-7][j]=720*sumsq[j]/count;}cout<<"n "<<n<<" score equalities "<<2*count<<" PASS"<<endl;}
for(int j=0;j<2;j++){int q=moments[2][j]-2*moments[1][j]+moments[0][j];assert(q==336);cout<<"macro q "<<j<<" "<<q<<endl;}cout<<"total "<<checks<<" PASS"<<endl;}
