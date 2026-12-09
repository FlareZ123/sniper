// Complete frequency-six quaternary saturation census, Agent 2.
// g++ -O3 -std=c++17 extremal_census.cpp -o extremal_census
// ./extremal_census 6 4 r0   (r0=0,1,2,3,4,5)
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
#include <string>
#include <array>
#include <unordered_set>
using namespace std;
struct DSU{
 vector<int> p,sz;vector<pair<int,int>> undo;
 DSU(int n):p(n),sz(n,1){iota(p.begin(),p.end(),0);}
 int root(int x)const{while(p[x]!=x)x=p[x];return x;}
 bool eq(int x,int y)const{return root(x)==root(y);}
 void join(int x,int y){x=root(x);y=root(y);if(x==y)return;if(sz[x]<sz[y])swap(x,y);undo.emplace_back(y,x);p[y]=x;sz[x]+=sz[y];}
 int mark()const{return undo.size();}
 void restore(int m){while((int)undo.size()>m){auto [y,x]=undo.back();undo.pop_back();p[y]=y;sz[x]-=sz[y];}}
};
using Eq=pair<int,int>;using Witness=vector<Eq>;using Choices=vector<Witness>;
int N,F,alphabet=0; uint64_t colorleaves=0,colornodes=0,words=0,pairbad=0,twosat=0,threesat=0; int maxlen=0; string maxword,pairword; unordered_set<string> seenwords; vector<int> colorVars; int fixed0=-1,fixed1=-1; vector<int> r,S,B,P,c;
vector<Choices> W;vector<Witness> squares;vector<int> result;
uint64_t patterns=0,arith=0,indicator=0,feasible=0,searchnodes=0;vector<uint64_t> byN;
bool forced_square(const DSU& d){
 for(const auto&s:squares){bool all=true;for(auto [a,b]:s)if(!d.eq(a,b)){all=false;break;}if(all)return true;}return false;
}
bool sat(const Witness&w,const DSU&d){for(auto [a,b]:w)if(!d.eq(a,b))return false;return true;}
void add(const Witness&w,DSU&d){for(auto [a,b]:w)d.join(a,b);}
// At a completed witness assignment, enumerate all quaternary coarsenings.
bool sf(const string& w){for(int h=1;2*h<=(int)w.size();h++)for(int a=0;a+2*h<=(int)w.size();a++)if(w.compare(a,h,w,a+h,h)==0)return false;return true;}
bool saturated(const string&w,char c){for(int b=0;b<=(int)w.size();b++){if((b>0&&w[b-1]==c)||(b<(int)w.size()&&w[b]==c))continue;string v=w;v.insert(v.begin()+b,c);if(sf(v))return false;}return true;}
bool evaluate(const vector<int>& color){
 string w;for(int i=0;i<N;i++)w+=c[i]?'0':char('1'+color[colorVars[i]]);
 array<char,4> map{};map[0]='0';char next='1';for(char& x:w){int z=x-'0';if(!map[z])map[z]=next++;x=map[z];}
 if(!seenwords.insert(w).second)return false;
 assert(sf(w)&&saturated(w,'0'));words++;
 if(N>maxlen){maxlen=N;maxword=w;cerr<<"new max "<<N<<" "<<w<<endl;}
 array<int,4> count{};for(char x:w)count[x-'0']++;
 int sat=1;for(int j=1;j<4;j++)if(count[j]&&saturated(w,char('0'+j))){sat++;if(2*(F+count[j])<=N){pairbad++;if(pairword.empty()){pairword=w;cerr<<"pairbad "<<j<<" "<<N<<" "<<w<<endl;}}}
 if(sat>=2)twosat++;if(sat>=3)threesat++;
 if(sat==4){result.assign(w.begin(),w.end());cerr<<"EXTREMAL "<<w<<endl;return true;}
 return false;
}
bool colorsearch(const vector<Witness>& constraints,vector<int>& color,int used,int left){
 colornodes++;
 vector<int> score(color.size(),0);
 for(const auto& q:constraints){
  bool different=false,open=false;
  for(auto [a,b]:q){
   if(color[a]>=0&&color[b]>=0&&color[a]!=color[b]){different=true;break;}
   if(color[a]<0||color[b]<0)open=true;
  }
  if(different)continue;
  if(!open)return false;
  for(auto [a,b]:q){if(color[a]<0)score[a]+=1+(color[b]>=0);if(color[b]<0)score[b]+=1+(color[a]>=0);}
 }
 if(!left)return evaluate(color);
 int v=-1;for(int j=0;j<(int)color.size();j++)if(color[j]<0&&(v<0||score[j]>score[v]))v=j;
 assert(v>=0);
 for(int k=0;k<min(used+1,alphabet-1);k++){
  color[v]=k;if(colorsearch(constraints,color,max(used,k+1),left-1))return true;color[v]=-1;
 }
 return false;
}
bool finish(const DSU& d){
 result.resize(N);if(!alphabet){for(int i=0;i<N;i++)result[i]=d.root(i);return true;}
 colorleaves++;
 vector<int> ids(N,-1),vars(N,-1);int nc=0;
 for(int i=0;i<N;i++)if(!c[i]){int x=d.root(i);if(ids[x]<0)ids[x]=nc++;vars[i]=ids[x];}
 vector<Witness> constraints;
 for(const auto& s:squares){Witness q;for(auto [a,b]:s)if(vars[a]!=vars[b]){int x=vars[a],y=vars[b];assert(x>=0&&y>=0);if(x>y)swap(x,y);q.emplace_back(x,y);}sort(q.begin(),q.end());q.erase(unique(q.begin(),q.end()),q.end());if(q.empty())return false;constraints.push_back(move(q));}
 sort(constraints.begin(),constraints.end());constraints.erase(unique(constraints.begin(),constraints.end()),constraints.end());
 colorVars=vars;vector<int> color(nc,-1);if(!colorsearch(constraints,color,0,nc))return false;
 for(int i=0;i<N;i++)result[i]=c[i]?0:color[vars[i]]+1;
 return true;
}
bool search(DSU&d){
 searchnodes++;int m=d.mark(),best=-1;vector<int> opts;
 for(int i=0;i<(int)W.size();i++){
  bool done=false;for(auto&w:W[i])if(sat(w,d)){done=true;break;}if(done)continue;
  vector<int> cand;for(int j=0;j<(int)W[i].size();j++){add(W[i][j],d);if(!forced_square(d))cand.push_back(j);d.restore(m);}
  if(cand.empty())return false;
  if(best<0||cand.size()<opts.size()){best=i;opts=move(cand);if(opts.size()==1)break;}
 }
 if(best<0)return finish(d);
 for(int j:opts){add(W[best][j],d);if(search(d))return true;d.restore(m);}return false;
}
// Exact possible inserted positions of all >=4-c witnesses from matching adjacent c gaps.
bool arithmetic(){
 for(int i=0;i<=F;i++){
  int L=r[i]; int lo=i==0?0:1,hi=i==F?L:L-1;
  if(lo>hi)continue;
  vector<uint64_t> mask(L+1,0);
  for(int a=lo;a<=hi;a++){
   if(i>0 && 2*a<=L+r[i-1])mask[a]|=uint64_t(1)<<(i-1);
   if(i<F && 2*(L-a)<=L+r[i+1])mask[a]|=uint64_t(1)<<i;
  }
  auto pos=[&](int j,int a){if(j==i)return (i==0?0:P[i-1]+1)+a;return j<i?P[j]:P[j-1]+1;};
  for(int h=2;2*h<=F+1;h++)for(int j=max(0,i-2*h+1);j<=min(i,F+1-2*h);j++){
   int half=(i-j)/h,base=j+half*h,other=j+(1-half)*h;
   int k=(i==base+h-1)?i-1:i;
   int corresponding=other+(k-base);
   int d0=pos(k+1,0)-pos(k,0);
   int target=pos(corresponding+1,0)-pos(corresponding,0);
   int a=(i==k)?d0-target:target-d0;
   if(a<lo||a>hi)continue;
   bool ok=true;for(int q=0;q<h-1;q++)if(pos(j+q+1,a)-pos(j+q,a)!=pos(j+h+q+1,a)-pos(j+h+q,a))ok=false;
   if(ok){int mateRank=i+(half?-h:h);int mate=mateRank<i?mateRank:mateRank-1;mask[a]|=uint64_t(1)<<mate;}
  }
  uint64_t prev=0;for(int a=lo;a<=hi;a++){
   uint64_t cand=mask[a];if(a>lo && (prev&(prev-1))==0)cand&=~prev;
   if(!cand)return false;prev=cand;
  }
 }
 return true;
}
struct Spec{int b,l,a,mate;};
// Enumerate all possible matching c/non-c indicators of a witness.
bool candidates(vector<vector<Spec>>& ws){
 uint64_t prev=0;bool prevNontrivial=false;
 for(int b=0;b<=N;b++){
  if((b>0&&c[b-1])||(b<N&&c[b])){prevNontrivial=false;continue;}
  auto sym=[&](int i){return i==b?1:c[i-(i>b)];};
  vector<Spec> out;uint64_t mask=0;
  for(int mate=0;mate<F;mate++){
   int q=P[mate]+(P[mate]>=b),l=abs(q-b);if(l<2||2*l>N+1)continue;
   int low=max(0,max(q,b)-2*l+1),high=min(min(q,b),N+1-2*l);
   // Inserted c cannot be last of first half or first of second half.
   if(b<q)low=max(low,b-l+2);else high=min(high,b-l-1);
   for(int a=low;a<=high;a++){
    bool ok=true;for(int i=a;i<a+l;i++)if(sym(i)!=sym(i+l)){ok=false;break;}
    if(ok){out.push_back({b,l,a,mate});mask|=uint64_t(1)<<mate;}
   }
  }
  // Consecutive nontrivial gaps lie in one run and cannot use the same mate.
  uint64_t cand=mask;if(prevNontrivial&&(prev&(prev-1))==0)cand&=~prev;
  if(!cand)return false;
  prev=cand;prevNontrivial=true;ws.push_back(move(out));
 }
 return true;
}
bool test(){
 N=F+accumulate(r.begin(),r.end(),0);if(N<4*F)return false;
 if(lexicographical_compare(r.rbegin(),r.rend(),r.begin(),r.end()))return false;
 patterns++;byN[N]++;seenwords.clear();P.clear();int pos=r[0];for(int i=0;i<F;i++){P.push_back(pos);pos+=1+r[i+1];}
 if(!arithmetic())return false;arith++;
 c.assign(N,0);for(int i:P)c[i]=1;vector<vector<Spec>> ws;
 if(!candidates(ws))return false;
 indicator++;
 DSU d(N);for(int i:P)d.join(i,P[0]);squares.clear();W.clear();
 for(int l=1;2*l<=N;l++)for(int a=0;a+2*l<=N;a++){
  vector<Eq> q;bool ok=true;for(int i=a;i<a+l;i++){if(c[i]!=c[i+l]){ok=false;break;}if(!c[i])q.emplace_back(i,i+l);}
  if(ok)squares.push_back(move(q));
 }
 if(forced_square(d))return false;
 for(const auto& specs:ws){
  Choices cand;
  for(auto [b,l,a,mate]:specs){
   Witness q;auto sym=[&](int i){return i==b?1:c[i-(i>b)];};
   for(int i=a;i<a+l;i++){int j=i+l;if(!sym(i))q.emplace_back(i-(i>b),j-(j>b));}
   int m=d.mark();add(q,d);if(!forced_square(d))cand.push_back(move(q));d.restore(m);
  }
  if(cand.empty())return false;
  sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());W.push_back(move(cand));
 }
 feasible++;return search(d);
}
bool gen(int i){
 if(i==F+1)return test();
 int lo=(i>0&&i<F)?1:0,hi=B[i];
 if(i>0&&i<F)hi=min(hi,r[i-1]+4*S[i]+4);
 if(i>1)lo=max(lo,r[i-1]-4*S[i-1]-4);
 if(i==0&&fixed0>=0){lo=max(lo,fixed0);hi=min(hi,fixed0);}if(i==1&&fixed1>=0){lo=max(lo,fixed1);hi=min(hi,fixed1);}
 for(int x=lo;x<=hi;x++){r[i]=x;if(gen(i+1))return true;}
 return false;
}
int main(int argc,char**argv){
 assert(argc>=3&&argc<=5);F=atoi(argv[1]);alphabet=atoi(argv[2]);if(argc>=4)fixed0=atoi(argv[3]);if(argc>=5)fixed1=atoi(argv[4]);assert(alphabet==0||alphabet==4);assert(1<=F&&F<=62);r.resize(F+1);S.resize(F+1);B.resize(F+1);
 for(int i=0;i<=F;i++)for(int h=2;2*h<=F+1;h++)S[i]+=max(0,min(i,F+1-2*h)-max(0,i-2*h+1)+1);
 B[0]=2*S[0]+1;for(int i=1;i<F;i++)B[i]=B[i-1]+4*S[i]+4;B[F]=2*S[F]+1;
 for(int i=F-1;i>0;i--)B[i]=min(B[i],B[i+1]+4*S[i]+4);
 int maxN=F+accumulate(B.begin(),B.end(),0);byN.resize(maxN+1);
 cout<<"F="<<F<<" S:";for(int x:S)cout<<" "<<x;cout<<" B:";for(int x:B)cout<<" "<<x;cout<<" maxN="<<maxN<<endl;
 bool yes=gen(0);
 cout<<"patterns="<<patterns<<" arithmetic="<<arith<<" indicator="<<indicator<<" feasible="<<feasible<<" nodes="<<searchnodes<<" colorleaves="<<colorleaves<<" colornodes="<<colornodes<<" yes="<<yes<<endl;
 cout<<"words="<<words<<" twosat="<<twosat<<" threesat="<<threesat<<" pairbad="<<pairbad<<" maxlen="<<maxlen<<" maxword="<<maxword<<" pairword="<<pairword<<endl;
 if(yes){cout<<"n="<<N<<" runs:";for(int x:r)cout<<" "<<x;cout<<"\nclasses:";for(int x:result)cout<<" "<<x;cout<<endl;return 1;}
}
