// Stage 1: complete ridge-profile census for an 88-point C set over F11.
// Run with no arguments, redirect stdout to classes88.log. Produces class_profiles.tsv.
// C++17, no external data, integer arithmetic throughout.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
#include <functional>
#include <numeric>
#include <fstream>
using namespace std;
constexpr int P=11;
int mod(int x){x%=P;return x<0?x+P:x;}
int pw(int a,int n){int z=1;for(;n;n>>=1,a=a*a%P)if(n&1)z=z*a%P;return z;}
int inv(int a){assert(a%P);return pw(mod(a),P-2);}
using Vec=vector<int>;
struct Profile {array<int,8>a;int v;int cls;};
map<uint64_t,int> classes;map<uint64_t,tuple<int,int,int>> classcodes;
uint64_t Z[11];
int cls(array<int,11> f,int d,int v){uint64_t best=UINT64_MAX,code=0;for(int z=0;z<P;z++)code+=Z[z]*f[z];for(int a=1;a<P;a++)for(int b=0;b<P;b++){uint64_t u=0;for(int z=0;z<P;z++)u+=Z[z]*f[(a*z+b)%P];best=min(best,u);}auto it=classes.emplace(best,classes.size());int c=it.first->second;classcodes[code]={c,d,v};return c;}
// profile polynomial with degree <= d, mass 11*m, values in [0,10].
vector<Profile> profiles[8][4];
int power[11][11];
void small_degrees(){int expect[5]={0,55,33,33,22};for(int d=1;d<=4;d++){int best=1000;array<int,5>a{};function<void(int)>rec=[&](int j){if(j==d+1){if(!a[d])return;int n=0;for(int x=0;x<P;x++){int z=0;for(int k=0;k<=d;k++)z+=a[k]*power[x][k];n+=z%P;}best=min(best,n);return;}for(int k=0;k<P;k++){a[j]=k;rec(j+1);}};rec(0);assert(best==expect[d]);cerr<<"minimum nonconstant exact degree "<<d<<" = "<<best<<"\n";}}
void gen_light(){Z[0]=1;for(int i=1;i<P;i++)Z[i]=P*Z[i-1];
 array<int,11> f{}; long long c[11]{};
 function<void(int,int)> rec=[&](int i,int rem){if(i==11){if(rem)return;
   array<int,11>a{};a[0]=f[0];for(int d=1;d<=10;d++){int s=0;for(int x=0;x<P;x++)s+=f[x]*power[x][10-d];a[d]=mod(-s);}int d=10;while(d>0&&!a[d])d--;c[d]++;
   if(d<=7){Profile b{};copy_n(a.begin(),8,b.a.begin());for(int x:f)b.v+=(x-1)*(x-1);b.cls=cls(f,d,b.v);for(int e=d;e<=7;e++)profiles[e][1].push_back(b);}return;}
   for(int k=0;k<=min(10,rem);k++){f[i]=k;rec(i+1,rem-k);}};
 rec(0,11);cerr<<"light exact degree counts";for(int d=0;d<=10;d++)cerr<<" "<<c[d];cerr<<"\n";
 ofstream out("class_profiles.tsv");for(auto [k,v]:classcodes){auto [c,d,w]=v;out<<k<<" "<<c<<" "<<d<<" "<<w<<"\n";}cerr<<"classes="<<classes.size()<<"\n";assert(classes.size()==31&&classcodes.size()==2905);assert(c[0]==1&&c[5]==44&&c[6]==220&&c[7]==2640&&c[8]==29150&&c[9]==320650&&c[10]==0);
}
void gen_heavy(int d,int m){
 // Enumerate all coefficient vectors exactly once, maintaining evaluation vector.
 array<int,8>a{};array<int,11>f{};uint64_t leaves=0;
 function<void(int)>rec=[&](int j){if(j>d){leaves++;int s=0,v=0;for(int x:f){s+=x;v+=(x-m)*(x-m);}if(s==P*m)profiles[d][m].push_back({a,v});return;}
  for(int k=0;k<P;k++){a[j]=k;rec(j+1);for(int x=0;x<P;x++)f[x]=mod(f[x]+power[x][j]);}};
 rec(0);cerr<<"heavy d="<<d<<" m="<<m<<" enumerated="<<leaves<<" profiles="<<profiles[d][m].size()<<"\n";
}
struct Node {array<int,11> ch;Vec variance;Vec cls;Node(){ch.fill(-1);}};
struct Trie {vector<Node> n{Node()};Trie(int d,int m){for(auto b:profiles[d][m]){int k=0;for(int j=d;j>=1;j--){int c=b.a[j];if(n[k].ch[c]<0){n[k].ch[c]=n.size();n.emplace_back();}k=n[k].ch[c];}n[k].variance.push_back(b.v);n[k].cls.push_back(b.cls);}for(auto& x:n){sort(x.variance.begin(),x.variance.end());x.variance.erase(unique(x.variance.begin(),x.variance.end()),x.variance.end());sort(x.cls.begin(),x.cls.end());x.cls.erase(unique(x.cls.begin(),x.cls.end()),x.cls.end());}}
};
vector<Vec> time_orbits(int r){set<Vec> unseen;Vec s;function<void(int)>gen=[&](int z){if((int)s.size()==r){unseen.insert(s);return;}for(int x=z;x<=P-(r-(int)s.size());x++){s.push_back(x);gen(x+1);s.pop_back();}};gen(0);vector<Vec> out;while(!unseen.empty()){auto t=*unseen.begin();out.push_back(t);for(int a=1;a<P;a++)for(int b=0;b<P;b++){Vec u;for(int x:t)u.push_back((a*x+b)%P);sort(u.begin(),u.end());unseen.erase(u);}}return out;}
struct Search{
 Vec t,m,W;int r,d;vector<Trie*> tr;int M[8][8][8]{};set<Vec> vars;set<Vec> classvecs;uint64_t leaves=0,stages[8]{};
 Search(Vec T,Vec mass,vector<Trie*> ts):t(T),m(mass),r(T.size()),d(r-1),tr(ts){for(int i=0;i<r;i++){int a=1;for(int j=0;j<r;j++)if(i!=j)a=mod(a*(t[i]-t[j]));W.push_back(inv(a));}
 // normalized coefficient vector at level degree d' is W_i*poly(t_i), deg poly<k=r-d'.
 for(int k=1;k<r;k++)for(int i=k;i<r;i++)for(int j=0;j<k;j++){int a=W[i]*inv(W[j])%P;for(int h=0;h<k;h++)if(h!=j)a=mod(a*(t[i]-t[h])*inv(t[j]-t[h]));M[k][i][j]=a;}}
 void emit(const Vec&state){leaves++;Vec v(r);function<void(int)>go=[&](int i){if(i==r){if(accumulate(v.begin(),v.end(),0)>0)vars.insert(v);return;}for(int z:tr[i]->n[state[i]].variance){v[i]=z;go(i+1);}};go(0);function<void(int)>cc=[&](int i){if(i==r){classvecs.insert(v);return;}for(int z:tr[i]->n[state[i]].cls){v[i]=z;cc(i+1);}};cc(0);}
 void level(int k,const Vec&state){if(k==r){emit(state);return;}stages[k]++;Vec c(k),next(r);function<void(int)>choose=[&](int j){if(j==k){for(int i=k;i<r;i++){int z=0;for(int h=0;h<k;h++)z+=M[k][i][h]*c[h];int b=tr[i]->n[state[i]].ch[z%P];if(b<0)return;next[i]=b;}level(k+1,next);return;}auto &n=tr[j]->n[state[j]];for(int z=0;z<P;z++)if(n.ch[z]>=0){c[j]=z;next[j]=n.ch[z];choose(j+1);}};choose(0);}
};
// Exact nonnegative integer combination of at most 12 directional variance vectors.
// DP by residual target and number of remaining directions. Can repeat.
bool feasible(const set<Vec>&vars,const Vec&target,Vec& witness){vector<Vec> a;for(auto v:vars){bool ok=true;for(size_t i=0;i<v.size();i++)if(v[i]>target[i])ok=false;if(ok)a.push_back(v);} // order by decreasing total mass, then lexicographic
 sort(a.begin(),a.end(),[](auto&x,auto&y){int sx=accumulate(x.begin(),x.end(),0),sy=accumulate(y.begin(),y.end(),0);return sx==sy?x<y:sx>sy;});
 set<pair<Vec,int>> bad;
 function<bool(Vec,int)> rec=[&](Vec res,int k){if(accumulate(res.begin(),res.end(),0)==0)return true;if(!k)return false;auto state=make_pair(res,k);if(bad.count(state))return false;
   // Each positive coordinate must be supplied by at least one future vector; choose sparsest possible suppliers.
   int pivot=-1,best=INT32_MAX;vector<int> cand;for(size_t i=0;i<res.size();i++)if(res[i]){vector<int> cur;int mx=0;for(int j=0;j<(int)a.size();j++)if(a[j][i]){bool ok=true;for(size_t h=0;h<res.size();h++)if(a[j][h]>res[h]){ok=false;break;}if(ok){cur.push_back(j);mx=max(mx,a[j][i]);}}if(mx*k<res[i]){bad.insert(state);return false;}if((int)cur.size()<best){pivot=i;best=cur.size();cand=move(cur);}}
   assert(pivot>=0);for(int j:cand){Vec rr=res;for(size_t h=0;h<rr.size();h++)rr[h]-=a[j][h];if(rec(rr,k-1)){witness.push_back(j);return true;}}bad.insert(state);return false;};
 bool ok=rec(target,12);if(ok){cerr<<" witness vectors";for(int j:witness){cerr<<" [";for(int v:a[j])cerr<<v<<",";cerr<<"]";}cerr<<"\n";}return ok;
}
void printv(const Vec &v){cout<<"[";for(auto x:v)cout<<x<<",";cout<<"]";}
int main(int argc,char**argv){for(int x=0;x<P;x++)for(int d=0;d<=10;d++)power[x][d]=pw(x,d);small_degrees();gen_light();int only=argc>1?stoi(argv[1]):0;int cases=0,remain=0;
 for(int r:{6,7,8}){if(only&&only!=r)continue;int d=r-1;vector<Trie> tr;tr.emplace_back(d,1);if(r<8){gen_heavy(d,2);tr.emplace_back(d,2);}if(r==6){gen_heavy(d,3);tr.emplace_back(d,3);}cerr<<"r="<<r<<" trie nodes";for(auto &u:tr)cerr<<" "<<u.n.size();cerr<<"\n";
 for(auto T:time_orbits(r)){vector<Vec> mass;if(r==8)mass.push_back(Vec(r,1));if(r==7)for(int i=0;i<r;i++){Vec v(r,1);v[i]=2;mass.push_back(v);}if(r==6){for(int i=0;i<r;i++){Vec v(r,1);v[i]=3;mass.push_back(v);v[i]=2;for(int j=i+1;j<r;j++){v[j]=2;mass.push_back(v);v[j]=1;}}}
 for(auto m:mass){cases++; // put light profiles first, since their trie is much smaller
 Vec order(r);iota(order.begin(),order.end(),0);stable_sort(order.begin(),order.end(),[&](int i,int j){return m[i]<m[j];});Vec TT,mm;vector<Trie*> ts;for(int i:order){TT.push_back(T[i]);mm.push_back(m[i]);ts.push_back(&tr[m[i]-1]);}Search s(TT,mm,ts);s.level(1,Vec(r,0));Vec target;for(int z:mm)target.push_back(P*P*z-P*z*z);Vec witness;bool ok=r<8?feasible(s.vars,target,witness):true; if(r<8)assert(!ok);if(r==8)assert(s.leaves==37753&&s.classvecs.size()==43&&s.vars.size()==42);remain+=(r<8&&ok);cout<<"r="<<r<<" T=";printv(TT);cout<<" m=";printv(mm);cout<<" leaves="<<s.leaves<<" vectors="<<s.vars.size()<<" stages=";for(int k=1;k<r;k++)cout<<s.stages[k]<<",";cout<<" variance_status="<<(r==8?"residual":ok?"feasible":"excluded")<<"\n"<<flush;if(r==8){cout<<"CLASSES "<<s.classvecs.size()<<"\n";for(auto v:s.classvecs){for(int c:v)cout<<c<<" ";cout<<"\n";}}}
 }
 }
 cout<<"TOTAL cases="<<cases<<" six-seven survivors="<<remain<<"\n";if(!only)assert(cases==156&&remain==0);
}
