// Independent Q30 checker. C++17, no external libraries or solver.
// Usage: g++ -O3 -std=c++17 review_b.cpp -o check && ./check q30_certificates.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Key=array<int,24>;
using Hist=array<int,16>;
using Tab=array<int,9>;
using V=vector<int>;
const int fact[]={1,1,2,6,24};
// Lexicographic ranking by order statistics, not Lehmer code.
map<V,int> ranks[5];
int rank_of(const V &v){V s=v; sort(s.begin(),s.end());V p;for(int x:v)p.push_back(lower_bound(s.begin(),s.end(),x)-s.begin());return ranks[v.size()].at(p);}
int rank3(int x,int y,int z){return 2*((x>y)+(x>z))+(y>z);}
int cat(int a,int b,int c){return (b>a)+(b>c);}
int tc(int a,int b,int c,int d){return 6+9*(a>d)+3*cat(a,b,d)+cat(a,c,d);}
int enc(char c){assert((c>='0'&&c<='9')||(c>='a'&&c<='v'));return c<='9'?c-'0':c-'a'+10;}
struct Pattern{int k,r,m;};
struct Cert{Key key;vector<int> ids;};
struct Feature{int constant=0; Key a{};};
// Direct signed pattern basis, not the interval summation formula:
// descent + contiguous correction + all left-adjacent and right-adjacent triples.
Feature feature(const V &p){
 Feature f;int n=p.size();for(int i=1;i<n;i++)f.constant+=p[i-1]>p[i];
 for(int i=0;i+2<n;i++){
   int x=p[i],y=p[i+1],z=p[i+2];int c=cat(x,y,z),b=6+9*(x>z);
   f.a[rank3(x,y,z)]++; f.constant-=(x>y)+(y>z);f.a[b+3*c+c]--;
 }
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){
   int x=p[i],y=p[j],z=p[k],b=6+9*(x>z),c=cat(x,y,z);
   if(j==i+1)f.a[b+3*c]++;
   if(k==j+1){f.a[b+c]++;f.a[b]--;}
 }
 return f;
}
int eval(const Key&k,const Feature&f){return f.constant+inner_product(k.begin(),k.end(),f.a.begin(),0);}
vector<Feature> fs[7];Hist target[7]{};
bool passes(const Key&k,int n){Hist h{};for(const auto &f:fs[n]){int v=eval(k,f);if(v<0||v>n*(n-1)/2||++h[v]>target[n][v])return false;}return h==target[n];}
// Independent finite table enumeration by choosing five pivot CELLS (0,1,2,3,6).
// Bounds are exact for each cell from all order-four permutations in that cell.
map<Hist,vector<Tab>> tables(const array<vector<int>,9>&b){
  int lo[9],hi[9];for(int c=0;c<9;c++){assert(!b[c].empty());lo[c]=-*min_element(b[c].begin(),b[c].end());hi[c]=6-*max_element(b[c].begin(),b[c].end());}
  map<Hist,vector<Tab>> ans;
  for(int a=lo[0];a<=hi[0];a++)for(int b1=lo[1];b1<=hi[1];b1++)for(int b2=lo[2];b2<=hi[2];b2++)for(int c1=lo[3];c1<=hi[3];c1++)for(int c2=lo[6];c2<=hi[6];c2++){
   Tab t{a,b1,b2,c1,c1+b1-a,c1+b2-a,c2,c2+b1-a,c2+b2-a};Hist h{};bool ok=true;
   for(int c=0;c<9&&ok;c++){
     if(t[c]<lo[c]||t[c]>hi[c]){ok=false;break;}
     for(int v:b[c])if(++h[v+t[c]]>target[4][v+t[c]]){ok=false;break;}
   }
   if(ok)ans[h].push_back(t);
  }
  return ans;
}
int main(int argc,char**argv){
 assert(argc==2);for(int k=1;k<=4;k++){V p(k);iota(p.begin(),p.end(),0);int r=0;do{ranks[k][p]=r++;}while(next_permutation(p.begin(),p.end()));assert(r==fact[k]);}
 vector<Pattern> patterns;for(int k=1;k<=4;k++)for(int r=0;r<fact[k];r++)for(int m=0;m<(1<<(k+1));m++)if(k-__builtin_popcount((unsigned)m)<=2)patterns.push_back({k,r,m});assert(patterns.size()==734);
 vector<Cert> certs;set<Key> given;ifstream in(argv[1]);string a,b;long long totalids=0;
 while(in>>a>>b){assert(a.size()==24&&b.size()%2==0&&!b.empty());Cert c;for(int j=0;j<24;j++)c.key[j]=enc(a[j])-8;for(int j=0;j<(int)b.size();j+=2){int id=32*enc(b[j])+enc(b[j+1]);assert(id<(int)patterns.size());c.ids.push_back(id);totalids++;}assert(given.insert(c.key).second);certs.push_back(c);}
 assert(in.eof()&&certs.size()==91&&totalids==1227);
 for(int n=1;n<=6;n++){V p(n);iota(p.begin(),p.end(),0);do{int inv=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)inv+=p[i]>p[j];target[n][inv]++;fs[n].push_back(feature(p));}while(next_permutation(p.begin(),p.end()));}
 set<Key> survivors;long long n4=0,n5=0,n6=0,zcount=0;array<int,6> z{0,1,1,2,2,3};
 do{
   zcount++;array<vector<int>,9> blocks[2];V p{0,1,2,3};do{int cell=tc(p[0],p[1],p[2],p[3])-6;int base=z[rank3(p[0],p[1],p[2])]+z[rank3(p[1],p[2],p[3])]-(p[1]>p[2]);blocks[cell/9][cell%9].push_back(base);}while(next_permutation(p.begin(),p.end()));
   auto left=tables(blocks[0]),right=tables(blocks[1]);
   for(const auto &[h,L]:left){Hist comp{};for(int j=0;j<16;j++)comp[j]=target[4][j]-h[j];auto it=right.find(comp);if(it==right.end())continue;
    for(const Tab&t:L)for(const Tab&u:it->second){Key k{};copy(z.begin(),z.end(),k.begin());copy(t.begin(),t.end(),k.begin()+6);copy(u.begin(),u.end(),k.begin()+15);n4++;
      if(!passes(k,5))continue;n5++;if(!passes(k,6))continue;n6++;assert(survivors.insert(k).second);
    }
   }
 }while(next_permutation(z.begin(),z.end()));
 cout<<"CENSUS "<<zcount<<" "<<n4<<" "<<n5<<" "<<n6<<endl;assert(zcount==180&&n4==422876&&n5==95&&n6==91&&survivors==given);
 // For every position subset, sort selected values and compute the exact flags.
 // For each certificate sum literal occurrences by subset relation of required flags.
 // Precompute contribution vectors from (k,relative order,available flags), using
 // direct pattern matching (no transform and no shared author code).
 array<int,91> contribution[5][24][32]{};
 for(int c=0;c<91;c++)for(int id:certs[c].ids){auto t=patterns[id];for(int m=0;m<(1<<(t.k+1));m++)if((m&t.m)==t.m)contribution[t.k][t.r][m][c]++;}
 long long comparisons=0,words=0;
 for(int n=1;n<=9;n++){
  struct Select{V pos;int mask;};vector<Select> sel;
  for(int s=1;s<(1<<n);s++){
    int k=__builtin_popcount((unsigned)s);if(k>4)continue;V pos;for(int i=0;i<n;i++)if((s>>i)&1)pos.push_back(i);int m=(pos.front()==0)|((pos.back()==n-1)<<k);for(int j=1;j<k;j++)if(pos[j]==pos[j-1]+1)m|=1<<j;sel.push_back({pos,m});
  }
  V p(n);iota(p.begin(),p.end(),0);long long nw=0;
  do{
    array<int,91> got{};
    for(const auto &s:sel){V vals;for(int j:s.pos)vals.push_back(p[j]);auto &row=contribution[vals.size()][rank_of(vals)][s.mask];for(int c=0;c<91;c++)got[c]+=row[c];}
    auto f=feature(p);for(int c=0;c<91;c++){assert(got[c]==eval(certs[c].key,f));comparisons++;}nw++;
  }while(next_permutation(p.begin(),p.end()));words+=nw;cout<<"N "<<n<<" "<<nw<<" words PASS"<<endl;
 }
 cout<<"PASS "<<words<<" permutations "<<comparisons<<" comparisons "<<totalids<<" listed terms"<<endl;assert(words==409113&&comparisons==37229283);
}
