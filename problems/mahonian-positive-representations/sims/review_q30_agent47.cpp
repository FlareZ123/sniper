// Independent Q30 review. C++17, standard library only.
// g++ -O3 -std=c++17 review.cpp -o review; ./review q30_certificates.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Key=array<int,24>;
using Hist=array<int,7>;
using Table=array<int,9>;
using Word=vector<int>;
struct Feature {array<int,24> cnt{}; int base=0;};
vector<Word> perms(int n){Word p(n);iota(p.begin(),p.end(),0);vector<Word> r;do{r.push_back(p);}while(next_permutation(p.begin(),p.end()));return r;}
int rankword(const Word &p){ // independent standardization by sorting indices
  int k=p.size();Word ix(k),q(k);iota(ix.begin(),ix.end(),0);
  sort(ix.begin(),ix.end(),[&](int a,int b){return p[a]<p[b];});
  for(int j=0;j<k;j++)q[ix[j]]=j;
  int result=0;for(int j=0;j<k;j++){int d=0;for(int h=j+1;h<k;h++)d+=q[h]<q[j];result=result*(k-j)+d;}return result;
}
int cat(int a,int b,int c){return (b<a)+(c<a);}
int cell(const Word &w,int l,int r){return (w[l]>w[r])*9+3*cat(w[l+1],w[l],w[r])+cat(w[r-1],w[l],w[r]);}
Feature feat(const Word &w){ // sum interval endpoint differences, including all short intervals
  Feature f;int n=w.size();for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
    if(j==i+1) f.base+=(w[i]>w[j]);
    else if(j==i+2){f.cnt[rankword({w[i],w[i+1],w[j]})]++; f.base-=(w[i]>w[i+1])+(w[i+1]>w[j]);}
    else f.cnt[6+cell(w,i,j)]++;
  }return f;
}
int evaluate(const Feature &f,const Key&k){int v=f.base;for(int i=0;i<24;i++)v+=f.cnt[i]*k[i];return v;}
vector<int> invHist(const vector<Word>&words){int n=words[0].size();vector<int> h(n*(n-1)/2+1);for(auto&w:words){int t=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)t+=w[i]>w[j];++h[t];}return h;}
bool sameHist(const vector<Feature>&f,const Key&k,const vector<int>&target){vector<int> h(target.size());for(auto&x:f){int y=evaluate(x,k);if(y<0||y>=int(h.size())||++h[y]>target[y])return false;}return h==target;}
// An additive table is determined by its three row-0 cells and the two
// constant differences of rows 1 and 2 from row 0. No row-difference
// interval sentinel: enumerate the actual choices in the first column.
map<Hist,vector<Table>> tables(const array<vector<int>,9>&bs,const Hist &target){
  Table lo{},hi{};for(int j=0;j<9;j++){assert(!bs[j].empty());lo[j]=-*min_element(bs[j].begin(),bs[j].end());hi[j]=6-*max_element(bs[j].begin(),bs[j].end());}
  map<Hist,vector<Table>> result;
  for(int a=lo[0];a<=hi[0];a++)for(int b=lo[1];b<=hi[1];b++)for(int c=lo[2];c<=hi[2];c++){
    for(int x=lo[3];x<=hi[3];x++){int d=x-a;if(b+d<lo[4]||b+d>hi[4]||c+d<lo[5]||c+d>hi[5])continue;
      for(int y=lo[6];y<=hi[6];y++){int e=y-a;if(b+e<lo[7]||b+e>hi[7]||c+e<lo[8]||c+e>hi[8])continue;
        Table t{a,b,c,x,b+d,c+d,y,b+e,c+e};Hist h{};bool ok=true;
        for(int j=0;j<9&&ok;j++)for(int v:bs[j]){int z=v+t[j];assert(z>=0&&z<=6);if(++h[z]>target[z]){ok=false;break;}}
        if(ok)result[h].push_back(t);
      }
    }
  }return result;
}
set<Key> census(){
  auto w4=perms(4),w5=perms(5),w6=perms(6);auto h4=invHist(w4),h5=invHist(w5),h6=invHist(w6);Hist target;copy(h4.begin(),h4.end(),target.begin());
  vector<Feature>f4,f5,f6;for(auto&w:w4)f4.push_back(feat(w));for(auto&w:w5)f5.push_back(feat(w));for(auto&w:w6)f6.push_back(feat(w));
  array<int,6>z{0,1,1,2,2,3};set<Key>ans;long long nz=0,n4=0,n5=0,n6=0;
  do{++nz;Key k{};copy(z.begin(),z.end(),k.begin());array<vector<int>,9>bs[2];for(int j=0;j<24;j++){int x=cell(w4[j],0,3);bs[x/9][x%9].push_back(evaluate(f4[j],k));}
    auto t0=tables(bs[0],target),t1=tables(bs[1],target);
    for(auto&[h,ts0]:t0){Hist other;for(int j=0;j<7;j++)other[j]=target[j]-h[j];auto it=t1.find(other);if(it==t1.end())continue;
      for(auto&t:ts0){copy(t.begin(),t.end(),k.begin()+6);for(auto&s:it->second){copy(s.begin(),s.end(),k.begin()+15);++n4;
        if(!sameHist(f5,k,h5))continue;++n5;if(!sameHist(f6,k,h6))continue;++n6;assert(ans.insert(k).second);
      }}
    }
  }while(next_permutation(z.begin(),z.end()));
  cout<<"CENSUS "<<nz<<" "<<n4<<" "<<n5<<" "<<n6<<"\n";assert(nz==180&&n4==422876&&n5==95&&n6==91);return ans;
}
int digit(char c){if('0'<=c&&c<='9')return c-'0';assert('a'<=c&&c<='v');return c-'a'+10;}
struct Pat{int k,rank,mask;};
int fact(int k){int f=1;for(int i=1;i<=k;i++)f*=i;return f;}
vector<Pat> vocabulary(){vector<Pat>p;for(int k=1;k<=4;k++)for(int rank=0;rank<fact(k);rank++)for(int m=0;m<(1<<(k+1));m++)if(k-__builtin_popcount((unsigned)m)<=2)p.push_back({k,rank,m});assert(p.size()==734);return p;}
// Compute counts in a different way: count tuples grouped by their EXACT
// realized flags. A superset zeta transform then gives required-flag counts.
struct PatternCounter{
  vector<Pat>p;vector<vector<vector<int>>>tuples; // n,k -> encoded position tuple
  PatternCounter():p(vocabulary()),tuples(10){for(int n=1;n<=9;n++){tuples[n].resize(5);for(int bits=1;bits<(1<<n);bits++){int k=__builtin_popcount((unsigned)bits);if(k<=4)tuples[n][k].push_back(bits);}}}
  array<int,734> counts(const Word&w){int n=w.size();int exact[5][24][32]={};
    for(int k=1;k<=4;k++)for(int bits:tuples[n][k]){
      int available=0,at=0,last=-2,rank=0;int selected[4];
      for(int j=0;j<n;j++)if(bits>>j&1){if(!at&&j==0)available|=1;if(at&&j==last+1)available|=1<<at;selected[at++]=w[j];last=j;}
      if(last==n-1)available|=1<<k;
      for(int i=0;i<k;i++){int d=0;for(int j=i+1;j<k;j++)d+=selected[j]<selected[i];rank=rank*(k-i)+d;}
      ++exact[k][rank][available];
    }
    for(int k=1;k<=4;k++)for(int r=0;r<fact(k);r++)for(int j=0;j<=k;j++)for(int m=0;m<(1<<(k+1));m++)if(!(m>>j&1))exact[k][r][m]+=exact[k][r][m|(1<<j)];
    array<int,734>counts;for(int j=0;j<734;j++){auto[k,r,m]=p[j];counts[j]=exact[k][r][m];}return counts;
  }
};
int main(int argc,char**argv){assert(argc==2);auto keys=census();ifstream in(argv[1]);assert(in);map<Key,vector<int>>cert;string s,t;long long numTerms=0;auto pats=vocabulary();while(in>>s>>t){assert(s.size()==24&&t.size()%2==0&&!t.empty());Key k;for(int j=0;j<24;j++)k[j]=digit(s[j])-8;vector<int>ids;for(size_t j=0;j<t.size();j+=2){int id=32*digit(t[j])+digit(t[j+1]);assert(id<int(pats.size()));ids.push_back(id);assert(pats[id].k<4||pats[id].mask!=0);}numTerms+=ids.size();assert(cert.emplace(k,ids).second);}
  set<Key>got;for(auto&[k,v]:cert)got.insert(k);assert(got==keys);assert(numTerms==1227);cout<<"CERT KEYS "<<got.size()<<" terms "<<numTerms<<"\n";
  PatternCounter counter;long long count=0,comparisons=0;
  // No fully dashed unanchored length-4 term occurs, so the sharpened
  // mixed-deletion argument needs n<=8 only. Replay n=9 too independently.
  for(int n=1;n<=9;n++){auto words=perms(n);for(auto&w:words){auto f=feat(w);auto c=counter.counts(w);++count;for(auto&[k,ids]:cert){int rhs=0;for(int id:ids)rhs+=c[id];int lhs=evaluate(f,k);if(lhs!=rhs){cerr<<"mismatch at n="<<n<<"\n";return 1;}++comparisons;}}
    cout<<"PASS n="<<n<<" words="<<count<<" comparisons="<<comparisons<<"\n";
  }assert(count==409113&&comparisons==37229283);
}
