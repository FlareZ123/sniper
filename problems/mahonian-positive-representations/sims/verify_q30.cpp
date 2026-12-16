#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Key=array<int,24>;
struct Pat {int k,rank,mask;};
struct Rec {Key key;vector<pair<int,int>> terms;};
int fact(int k){int f=1;while(k>1)f*=k--;return f;}
int pop(int x){int c=0;while(x){c+=x&1;x>>=1;}return c;}
// Independent rank implementation: lexicographic Lehmer rank of relative order.
int rankperm(const int *x,int k){int r=0;for(int i=0;i<k;i++){int t=0;for(int j=i+1;j<k;j++)t+=x[j]<x[i];r=r*(k-i)+t;}return r;}
int cell(int a,int b,int c,int d){int g=a>d,l=min(a,d),h=max(a,d);int i=int(b>l)+int(b>h),j=int(c>l)+int(c>h);return 9*g+3*i+j;}
vector<long long> mah(int n){vector<long long>a{1};for(int m=2;m<=n;m++){vector<long long>b(a.size()+m-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<m;j++)b[i+j]+=a[i];a=move(b);}return a;}
int main(int argc,char**argv){if(argc<3){cerr<<"usage: verify_q30 certificate.txt candidates.txt\n";return 1;}vector<Pat>P;for(int k=1;k<=4;k++)for(int r=0;r<fact(k);r++)for(int m=0;m<(1<<(k+1));m++){int internal=(m>>1)&((1<<(k-1))-1);int blocks=k-pop(internal), anchors=(m&1)+(m>>k);if(blocks-anchors<=2)P.push_back({k,r,m});}assert(P.size()==734);
 vector<Rec> C;ifstream in(argv[1]);assert(in);Key key;set<Key> keys;string a,b;const string alpha="0123456789abcdefghijklmnopqrstuv";auto digit=[&](char c){auto j=alpha.find(c);assert(j!=string::npos);return int(j);};
 while(in>>a){assert(bool(in>>b)&&a.size()==24&&!b.empty()&&b.size()%2==0);for(int j=0;j<24;j++)key[j]=digit(a[j])-8;Rec x{key,{}};vector<int> counts(P.size());for(size_t j=0;j<b.size();j+=2){int id=32*digit(b[j])+digit(b[j+1]);assert(id>=0&&id<(int)P.size());counts[id]++;}for(size_t j=0;j<counts.size();j++)if(counts[j])x.terms.push_back({int(j),counts[j]});assert(keys.insert(key).second);for(int g=0;g<2;g++)for(int i=0;i<3;i++)for(int j=0;j<3;j++)assert(key[6+9*g+3*i+j]+key[6+9*g]==key[6+9*g+3*i]+key[6+9*g+j]);C.push_back(move(x));}assert(in.eof()&&C.size()==91);
 ifstream cand(argv[2]);set<Key> expected;while(cand>>key[0]){for(int j=1;j<24;j++)assert(bool(cand>>key[j]));assert(expected.insert(key).second);}assert(expected==keys);
 const int K=91;using V=array<int,K>;array<vector<V>,5>L;
 for(int k=1;k<=4;k++)L[k].resize(fact(k)*(1<<(k+1)));
 for(int q=0;q<K;q++)for(auto [id,c]:C[q].terms){auto p=P[id];for(int a=0;a<(1<<(p.k+1));a++)if((a&p.mask)==p.mask)L[p.k][p.rank*(1<<(p.k+1))+a][q]+=c;}
 long long total=0;
 for(int n=1;n<=9;n++){vector<int>w(n);iota(w.begin(),w.end(),0);vector<vector<long long>> hist(K,vector<long long>(n*(n-1)/2+1));long long np=0;struct Tuple{array<int,4>i;int k,avail;};vector<Tuple>T;for(int mask=1;mask<(1<<n);mask++){int k=pop(mask);if(k>4)continue;Tuple t{{},k,0};int j=0;for(int i=0;i<n;i++)if(mask>>i&1)t.i[j++]=i;int a=(t.i[0]==0)+((t.i[k-1]==n-1)<<k);for(int j=1;j<k;j++)if(t.i[j]==t.i[j-1]+1)a|=1<<j;t.avail=a;T.push_back(t);}
 do {V sum{};for(const auto&t:T){int x[4];for(int j=0;j<t.k;j++)x[j]=w[t.i[j]];int r=rankperm(x,t.k);const auto&u=L[t.k][r*(1<<(t.k+1))+t.avail];for(int q=0;q<K;q++)sum[q]+=u[q];}
 array<int,24>cnt{};int base=0;if(n==2)base=w[0]>w[1];if(n>=3){for(int i=0;i<n-2;i++)cnt[rankperm(w.data()+i,3)]++;for(int i=1;i<n-2;i++)base-=w[i]>w[i+1];for(int i=0;i<n;i++)for(int j=i+3;j<n;j++)cnt[6+cell(w[i],w[i+1],w[j-1],w[j])]++;}
 for(int q=0;q<K;q++){int target=base+inner_product(C[q].key.begin(),C[q].key.end(),cnt.begin(),0);if(sum[q]!=target){cerr<<"Mismatch n="<<n<<" permutation=";for(int x:w)cerr<<x+1;cerr<<" q="<<q<<" got="<<sum[q]<<" expected="<<target<<'\n';return 2;}assert(target>=0&&target<(int)hist[q].size());hist[q][target]++;}np++;
 }while(next_permutation(w.begin(),w.end()));for(auto&h:hist)assert(h==mah(n));total+=np;cout<<"n="<<n<<" permutations="<<np<<" equality+distribution checks="<<np*K<<'\n';}
 cout<<"PASS "<<K<<" exact positive certificates, "<<total<<" permutations, "<<total*K<<" comparisons\n";
}
