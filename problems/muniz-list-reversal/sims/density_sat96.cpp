// Agent 96: exact literal path coverage via incremental SAT + independent LRAT replay.
// Requires CaDiCaL C API and the native VerifyCNF executable. Assertions ON.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <unistd.h>
#include <sys/wait.h>
using namespace std;
extern "C" {
struct CCaDiCaL;
CCaDiCaL* ccadical_init();
void ccadical_release(CCaDiCaL*);
void ccadical_add(CCaDiCaL*,int);
void ccadical_set_option(CCaDiCaL*,const char*,int);
int ccadical_solve(CCaDiCaL*);
int ccadical_val(CCaDiCaL*,int);
}
using Word=vector<int>;using Path=vector<Word>;
using Clause=vector<int>;
using Block=array<bool,256>;
struct SAT {
 CCaDiCaL* s=ccadical_init();
 int nv; vector<Clause> cnf;
 SAT(int n):nv(n){ccadical_set_option(s,"quiet",1);}
 ~SAT(){ccadical_release(s);}
 void add(Clause c){for(int x:c){assert(x&&abs(x)<=nv);ccadical_add(s,x);}ccadical_add(s,0);cnf.push_back(move(c));}
 int var(){return ++nv;}
 // Totalizer outputs: node[j-1] means >=j true inputs. Truncated at R.
 vector<int> totalizer(const vector<int>& v,int R){
  assert(!v.empty()&&R>=1);if(v.size()==1)return v;
  size_t h=v.size()/2;
  vector<int> l(v.begin(),v.begin()+h),u(v.begin()+h,v.end());
  auto a=totalizer(l,R),b=totalizer(u,R);
  int A=a.size(),B=b.size(),C=min(R,A+B);vector<int> c(C);
  for(int&x:c)x=var();
  for(int i=0;i<=A;i++)for(int j=0;j<=B;j++){
   if(i+j>0&&i+j<=C){Clause q;if(i)q.push_back(-a[i-1]);if(j)q.push_back(-b[j-1]);q.push_back(c[i+j-1]);add(move(q));}
   if(i+j<C){Clause q{-c[i+j]};if(i<A)q.push_back(a[i]);if(j<B)q.push_back(b[j]);add(move(q));}
  }
  return c;
 }
 void exact(const vector<int>& v,int r){assert(r>=0&&r<(int)v.size());auto c=totalizer(v,r+1);if(r)add({c[r-1]});add({-c[r]});}
 int solve(){return ccadical_solve(s);}
 Block model(int cap,int r){Block f{};int k=0;for(int x=1;x<=cap;x++){int v=ccadical_val(s,x);assert(v==x||v==-x);f[x]=v>0;k+=f[x];}assert(k==r);return f;}
 void write(const string& path){ofstream o(path);o<<"p cnf "<<nv<<" "<<cnf.size()<<"\n";for(auto&c:cnf){for(int x:c)o<<x<<" ";o<<"0\n";}o.close();assert(o);}
};
int launch(const vector<string>& args){pid_t p=fork();assert(p>=0);if(!p){vector<char*> a;for(auto&x:args)a.push_back(const_cast<char*>(x.c_str()));a.push_back(nullptr);execv(a[0],a.data());_exit(127);}int status;assert(waitpid(p,&status,0)==p);return WIFEXITED(status)?WEXITSTATUS(status):-1;}
int threshold(int r){return 4*((9*r+3)/4)+2*r+26;}
bool analytic(int cap,int a,int b,int r){
 int d=b-a,H=(a-1)/2;
 if(H>=(9*r+3)/4+6)return true;
 if(d<=a&&(d-1)/2>r)return true;
 if(d>a&&(d-1)/2>r+min(r,d-a-1)+2)return true;
 if(max(1,a+b-cap)+2*r+2<=(b-1)/2)return true;
 assert(a+b<=threshold(r));return false;
}
struct Cover {
 int cap,a,b,r;bool tr;SAT sat;
 unordered_set<string> footprints;uint64_t iterations=0, bfsPair=0,bfsTriple=0;
 Cover(int N,int x,int y,int R,bool T):cap(N),a(x),b(y),r(R),tr(T),sat(N){
  vector<int> vars;
  for(int x=1;x<=cap;x++){if(x==a||x==b||(tr&&x==cap))sat.add({-x});else vars.push_back(x);}
  sat.exact(vars,r);
 }
 int paircap()const{return cap-int(tr);}
 bool valid(const Word&w,int c,const Block& F={})const{Block used=F;for(int x:w){if(x<=0||x>c||used[x])return false;used[x]=true;}return !w.empty();}
 bool merge(const Word&x,const Word&y)const{if(x.size()!=y.size()+1)return false;for(size_t i=0;i<y.size();i++){bool ok=true;for(size_t j=0;j<y.size();j++)if(y[j]!=(j<i?x[j]:j==i?x[j]+x[j+1]:x[j+1])){ok=false;break;}if(ok)return true;}return false;}
 bool add(const Path&p,bool t=false){
  assert(!p.empty()&&(!t||tr));
  assert(p.front()==(t?Word{cap,a,b}:Word{a,b}));
  assert(p.back()==(t?Word{cap,b,a}:Word{b,a}));
  Block f{};for(size_t i=0;i<p.size();i++){if(!valid(p[i],t?cap:paircap()))return false;if(i)assert(merge(p[i-1],p[i])||merge(p[i],p[i-1]));for(int x:p[i])f[x]=true;}
  f[a]=f[b]=false;if(t)f[cap]=false;
  string key;Clause c;for(int x=1;x<=cap;x++)if(f[x]){key.push_back(char(x));c.push_back(x);}
  if(!footprints.insert(key).second)return false;
  sat.add(move(c));return true;
 }
 void seed(){
  int S=a+b,d=b-a,c=paircap();
  for(int x=max(1,S-c);x<=c;x++)if(x!=a&&x!=b&&2*x!=S){int y=S-x;Word p=x>a?Word{a,x-a,y}:Word{x,a-x,b};Word q=b>x?Word{x,b-x,a}:Word{b,x-b,y};add({{a,b},p,{x,y},q,{b,a}});}
  for(int x=1;x<b;x++){int y=b-x;add({{a,b},{a,x,y},{a+x,y},{x,a,y},{x,a+y},{x,y,a},{b,a}});}
  for(int p=1;p<a;p++){int x=a-p;add({{a,b},{x,p,b},{x,p,d,a},{x,p+d,a},{b,a}});}
  if(tr)for(int x=1;x<=cap-b;x++)add({{cap,a,b},{cap-x,x,a,b},{cap-x,a+x,b},{cap-x,a+x,d,a},{cap-x,b+x,a},{cap-x,x,b,a},{cap,b,a}},true);
  // All two-buffer paths, not just the first one found for a SAT model.
  for(int p=1;p<a;p++)for(int q=1;q<a&&d+p+q<=c;q++){
   int x=a-p,y=a-q,t=d+p+q;
   add({{a,b},{x,p,b},{x,p,d+q,y},{x,t,y},{x,d+p,q,y},{b,q,y},{b,a}});
  }
  // All three-part refinements of b, commuting a across each part.
  int h=c-a;
  for(int x=1;x<=h&&x<b;x++)for(int y=1;y<=h&&y<b-x;y++){
   int z=b-x-y;if(z>h)continue;
   add({{a,b},{a,x,b-x},{a,x,y,z},{a+x,y,z},{x,a,y,z},{x,a+y,z},{x,y,a,z},{x,y,a+z},{x,y,z,a},{x,b-x,a},{b,a}});
  }
 }
 static string enc(const Word&w){string s;for(int x:w)s.push_back(char(x));return s;}
 static Word dec(const string&s){Word w;for(unsigned char x:s)w.push_back(x);return w;}
 bool transfer(const Block&F){
  int S=a+b,c=paircap();vector<int> prev(c+1,-1),q{a};vector<Word> via(c+1);prev[a]=a;
  for(size_t i=0;i<q.size();i++){int x=q[i];if(x==b){vector<int> chain;for(int z=b;;z=prev[z]){chain.push_back(z);if(z==a)break;}reverse(chain.begin(),chain.end());Path p{{a,b}};for(size_t j=1;j<chain.size();j++){int z=chain[j];p.push_back(via[z]);p.push_back({z,S-z});}return add(p);}
   for(int z=max(1,S-c);z<=c;z++)if(prev[z]<0&&valid({z,S-z},c,F)){Word w{min(x,z),abs(z-x),S-max(x,z)};if(valid(w,c,F)){prev[z]=x;via[z]=w;q.push_back(z);}}
  }return false;
 }
 bool bfs(const Block&F,bool t){
  int c=t?cap:paircap();string start=enc(t?Word{cap,a,b}:Word{a,b}),target=enc(t?Word{cap,b,a}:Word{b,a});
  vector<string> front[2]={{start},{target}};unordered_map<string,string> prev[2]={{{start,{}}},{{target,{}}}};
  while(!front[0].empty()&&!front[1].empty()){
   if(prev[0].size()+prev[1].size()>2000000)return false;
   int side=front[0].size()<=front[1].size()?0:1;vector<string> next;string meet;
   for(const auto&s:front[side]){
    auto ins=[&](Word w){if(!valid(w,c,F))return;string z=enc(w);if(prev[side].emplace(z,s).second){if(prev[1-side].count(z))meet=z;next.push_back(z);}};
    Word w=dec(s);
    for(size_t i=0;i+1<w.size()&&meet.empty();i++){Word v=w;v[i]+=v[i+1];v.erase(v.begin()+i+1);ins(v);}
    for(size_t i=0;i<w.size()&&meet.empty();i++)for(int x=1;x<w[i]&&meet.empty();x++){Word v=w;v[i]-=x;v.insert(v.begin()+i,x);ins(v);}
    if(!meet.empty())break;
   }
   if(!meet.empty()){Path p;for(string z=meet;!z.empty();z=prev[0].at(z))p.push_back(dec(z));reverse(p.begin(),p.end());for(string z=prev[1].at(meet);!z.empty();z=prev[1].at(z))p.push_back(dec(z));return add(p,t);}
   front[side]=move(next);
  }return false;
 }
 bool run(){
  seed();
  for(;;){
   int status=sat.solve();if(status==20)return true;assert(status==10);iterations++;
   Block F=sat.model(cap,r);
   assert(!F[a]&&!F[b]&&(!tr||!F[cap]));
   for(const auto&key:footprints){bool hit=false;for(unsigned char x:key)hit|=F[x];assert(hit);}
   if(transfer(F))continue;
   if(bfs(F,false)){bfsPair++;continue;}
   if(tr&&bfs(F,true)){bfsTriple++;continue;}
   cerr<<"FAIL cap="<<cap<<" a="<<a<<" b="<<b<<" r="<<r<<" tr="<<tr<<" F=";for(int x=1;x<=cap;x++)if(F[x])cerr<<x<<",";cerr<<"\n";return false;
  }
 }
 bool certify(const string&cad,const string&verify,const string&base){
  string cnf=base+".cnf",proof=base+".lrat";
  sat.write(cnf);
  if(launch({cad,"-q","--lrat","--binary=false",cnf,proof})!=20)return false;
  if(launch({verify,cnf,proof})!=0)return false;
  remove(cnf.c_str());remove(proof.c_str());return true;
 }
};
int main(int argc,char**argv){
 assert(argc==8||argc==10);
 int lo=atoi(argv[1]),hi=atoi(argv[2]),r=atoi(argv[3]),mode=atoi(argv[4]);assert(lo>2&&hi<=255&&lo<=hi&&r>=0&&(mode==1||mode==2));bool tr=mode==2;
 string cad=argv[5],verify=argv[6],base=string(argv[7])+"-"+to_string(getpid());
 for(int n=lo;n<=hi;n++){uint64_t total=0,skip=0,checked=0,it=0,paths=0,bp=0,bt=0;int c=n-int(tr);int amin=argc==10?atoi(argv[8]):1,amax=argc==10?atoi(argv[9]):c-1;
  for(int a=amin;a<=min(amax,c-1);a++)for(int b=tr?a+1:c;b<=c;b++)if(a+b>n){
   total++;if(analytic(c,a,b,r)){skip++;continue;}
   Cover x(n,a,b,r,tr);if(!x.run())return 1;
   if(!x.certify(cad,verify,base)){cerr<<"LRAT FAIL "<<n<<","<<a<<","<<b<<"\n";return 2;}
   checked++;it+=x.iterations;paths+=x.footprints.size();bp+=x.bfsPair;bt+=x.bfsTriple;
  }
  assert(total==skip+checked);if(argc==8){uint64_t want=0;for(int a=1;a<c;a++)for(int b=tr?a+1:c;b<=c;b++)want+=a+b>n;assert(total==want);}
  cout<<"PASS n="<<n<<" r="<<r<<" mode="<<mode<<" total="<<total<<" analytic="<<skip<<" certified="<<checked<<" iterations="<<it<<" footprints="<<paths<<" pairbfs="<<bp<<" triplebfs="<<bt<<endl;
 }
}
