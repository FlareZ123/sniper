// g++ -O3 -std=c++17 check_gap_max.cpp -o check_gap_max
// python3 enum_max_kernels.py 12 | ./check_gap_max
// Rank-four only; all relevant cases pass upper pattern counts.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <sstream>
#include <vector>
using namespace std;
using U=uint64_t;
struct Edge{int u,v,l;};
struct Check{
 int q,b,root,E;vector<Edge> e;vector<int> deg;U total=0,univ=0,degreePass=0,patternPass=0,exactPass=0,bad=0;long long worst=0;
 void test(int lsum){
  ++total;int r=b-1+lsum;if(deg[root]==r){++univ;return;}
  vector<pair<int,int>> cases;
  int eps=deg[root]==2;
  if(r>21+2*eps)return;
  for(int d=11;d<=12;d++)for(int s=0;s<=2-eps;s++)if(r>s&&r+s>=2*d&&(q==d||(q==d-1&&s==2)))cases.push_back({d,s});
  if(cases.empty())return;
  ++degreePass;
  auto pass=[&](U a,U bb){for(auto [d,s]:cases)if(((U(1)<<r)-a)*(U(1)<<s)+r+s+d+5<=bb+(U(1)<<s)-1)return false;return true;};
  U a0=0,b0=0,all=U(1)<<r;int Smax=1<<b;
  U T[128],cross[128],F[128];
  for(int s=0;s<Smax;s++){
   U t=1,c=1;for(auto x:e){int k=(s>>x.u&1)+(s>>x.v&1);if(k==2)t*=1+x.l*(x.l+1)/2;else if(k==1)c*=x.l+1;}
   T[s]=t;cross[s]=c;
   if(s) {if(s>>root&1)a0+=t*c;else b0+=t*c;}
  }
  U intervals=0;for(auto x:e)intervals+=x.l*(x.l+1)/2;b0+=intervals;
  assert(a0<=all&&b0<all);
  if(pass(a0,b0)){++patternPass;return;}
  U a=0,bb=intervals;F[0]=0;
  for(int s=1;s<Smax;s++){
   U f=T[s];int low=s&-s;
   for(int sub=(s-1)&s;sub;sub=(sub-1)&s){if(!(sub&low))continue;int rest=s^sub;U w=1;
    for(auto x:e)if(((sub>>x.u&1)&&(rest>>x.v&1))||((sub>>x.v&1)&&(rest>>x.u&1))){w*=x.l*(x.l+1)/2;if(!w)break;}
    U z=F[sub]*T[rest]*w;assert(f>=z);f-=z;
   }
   F[s]=f;if(s>>root&1)a+=f*cross[s];else bb+=f*cross[s];
  }
  assert(a<=a0&&bb<=b0&&a<all);
  if(pass(a,bb)){++exactPass;return;}
  ++bad;
  if(bad<=20){cerr<<"BAD q="<<q<<" r="<<r<<" a="<<a<<" b="<<bb<<" root="<<root<<" edges ";for(auto x:e)cerr<<x.u<<","<<x.v<<","<<x.l<<";";cerr<<"\n";}

 }
 void gen(int i,int ls,int n3,int n4){
  if(i==E){test(ls);return;}
  int lo=0;if(i&&e[i].u==e[i-1].u&&e[i].v==e[i-1].v)lo=max(1,e[i-1].l);
  for(int l=lo;l<=4;l++){
   int a=n3+(l==3),c=n4+(l==4);if(c>=2||(!c&&a>4)||(c&&a>2))continue;
   e[i].l=l;gen(i+1,ls+l,a,c);
  }
 }
 void run(){
  for(auto &x:e)if(x.u>x.v)swap(x.u,x.v);
  sort(e.begin(),e.end(),[](auto a,auto b){return a.u!=b.u?a.u<b.u:a.v<b.v;});
  E=e.size();deg.assign(b,0);for(auto x:e)++deg[x.u],++deg[x.v];gen(0,0,0,0);
  cout<<"q="<<q<<" b="<<b<<" root="<<root<<" total="<<total<<" universal="<<univ<<" candidates="<<degreePass<<" pattern="<<patternPass<<" exact="<<exactPass<<" bad="<<bad<<" worst="<<worst<<"\n";cout.flush();
 }
};
int main(){
 string line;U total=0,bad=0,candidates=0,patterns=0;
 while(getline(cin,line)){
  if(line.empty()||line[0]!='K')continue;
  istringstream s(line);char k;int q,b,g;s>>k>>q>>b>>g;if(q<10)continue;
  vector<Edge> e;vector<int> reps;
  for(int z=0;z<g;z++){int i,j,m;s>>i>>j>>m;reps.push_back(e.size());for(int t=0;t<m;t++)e.push_back({i,j,0});}
  for(int r=0;r<b;r++){Check C;C.q=q;C.b=b;C.root=r;C.e=e;C.run();total+=C.total;bad+=C.bad;candidates+=C.degreePass;patterns+=C.patternPass;}
  for(int h:reps){Check C;C.q=q;C.b=b+1;C.root=b;C.e=e;auto x=C.e[h];C.e.erase(C.e.begin()+h);C.e.push_back({x.u,b,0});C.e.push_back({x.v,b,0});C.run();total+=C.total;bad+=C.bad;candidates+=C.degreePass;patterns+=C.patternPass;}
 }
 cout<<"ALL total="<<total<<" bad="<<bad<<"\n";
 assert(total==33838712&&candidates==4039326&&patterns==candidates);
 return bad?1:0;
}
