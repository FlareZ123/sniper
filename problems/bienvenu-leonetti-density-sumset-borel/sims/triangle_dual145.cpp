#include <bits/stdc++.h>
using namespace std;
using U64=uint64_t;
const U64 Q=12252240; // lcm(1,...,18)
using Pt=pair<int,int>;
int norm(Pt p){auto [a,b]=p;return max({abs(a),abs(b),abs(a+b)});}
Pt add(Pt a,Pt b){return {a.first+b.first,a.second+b.second};}
Pt sub(Pt a,Pt b){return {a.first-b.first,a.second-b.second};}
int main(int argc,char**argv){
 int k=argc>1?atoi(argv[1]):3; if(k<1||k>3)return 2;
 vector<Pt> pts;for(int r=0;r<=3;r++)for(int a=-r;a<=r;a++)for(int b=-r;b<=r;b++)if(norm({a,b})==r)pts.push_back({a,b});
 assert(pts.size()==37);map<Pt,int> id;for(int i=0;i<37;i++)id[pts[i]]=i;
 vector<Pt> F{{0,0},{1,0},{0,1}};vector<array<U64,3>> copies(19);
 for(int i=0;i<19;i++){int j=0;for(auto a:F){U64 m=0;for(auto b:F)m|=1ull<<id.at(add(pts[i],sub(b,a)));copies[i][j++]=m;}}
 const U64 inner=(1ull<<19)-1;U64 total=0,leaves=0,expanded=0;
 for(U64 mask=1;mask<(1ull<<19);mask+=2){
  bool covered=false;for(auto e:copies[0])if((e&mask)==e)covered=true;if(covered)continue;
  vector<int> zs;U64 candidate=1;
  for(int z=1;z<=6;z++)if(!(mask>>z&1)){zs.push_back(z);for(auto e:copies[z])candidate|=e&mask;}
  // Only these original ones affect denominators at relevant zeros.
  vector<int> ys;U64 fixedU=0,need=0;vector<vector<U64>> maybe;
  for(int y=0;y<19;y++)if(candidate>>y&1){
   bool iscovered=false;vector<U64> tests;
   for(U64 e:copies[y]){if((e&inner&~mask)!=0)continue;U64 unknown=e&~inner;if(!unknown){iscovered=true;break;}tests.push_back(unknown);}
   if(iscovered)continue;if(tests.empty())fixedU|=1ull<<y;
   else{ys.push_back(y);maybe.push_back(tests);for(auto t:tests)need|=t;}
  }
  vector<vector<pair<U64,int>>> zterms;
  for(int z:zs){vector<pair<U64,int>> ts;for(U64 e:copies[z]){int zeros=3-__builtin_popcountll(e&mask);if(zeros<=2)ts.emplace_back(e,zeros==1?k:1);}zterms.push_back(ts);}
  vector<vector<int>> central;for(auto e:copies[0]){vector<int> c;for(int j=0;j<(int)zs.size();j++)if(e>>zs[j]&1)c.push_back(j);central.push_back(c);}
  U64 multiplicity=1ull<<(18-__builtin_popcountll(need));
  for(U64 out=need;;out=(out-1)&need){
   U64 U=fixedU;for(int j=0;j<(int)ys.size();j++){bool cov=false;for(U64 e:maybe[j])if((out&e)==e){cov=true;break;}if(!cov)U|=1ull<<ys[j];}
   assert(U&1);int D[6]{};for(int j=0;j<(int)zs.size();j++)for(auto [e,r]:zterms[j])D[j]+=r*__builtin_popcountll(U&e);
   U64 w=Q;for(auto &cs:central){U64 c=0;for(int j:cs){assert(D[j]>0&&D[j]<=18&&Q%D[j]==0);c+=Q/D[j];}if(cs.size()==1)c*=k;w=min(w,c);}
   total+=w*multiplicity;leaves++;expanded+=multiplicity;if(!out)break;
  }
 }
 const U64 den=Q*(1ull<<37);
 assert(expanded==27ull*(1ull<<30));
 cout<<"k="<<k<<" leaves="<<leaves<<" expanded="<<expanded<<" numerator="<<total<<" denominator="<<den<<" value="<<setprecision(12)<<double(total)/den<<"\n";
 if(k==3){assert(leaves==73862592);assert(total==147412404933420000ull);assert((__uint128_t)total*1000>(__uint128_t)den*87);}
}
