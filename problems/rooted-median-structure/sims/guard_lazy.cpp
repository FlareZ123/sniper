// Incremental necessary-clause search for rank-three AM NoBad families.
// Every added clause is an instance of a theorem described in the proof note.
// The final base+cuts file can be replayed independently with LRAT.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using namespace std;
extern "C" {
void *ccadical_init(); void ccadical_release(void*); void ccadical_add(void*,int);
int ccadical_solve(void*); int ccadical_val(void*,int);
void ccadical_freeze(void*,int); void ccadical_set_option(void*,const char*,int);
void ccadical_limit(void*,const char*,int); void ccadical_set_terminate(void*,void*,int(*)(void*));
}
int pc(int x){return __builtin_popcount((unsigned)x);} int lb(int x){return x&-x;}
vector<int> subs(int m){vector<int> r; for(int a=m;;a=(a-1)&m){r.push_back(a);if(!a)break;}return r;}
struct Engine{
 int d,n,D,nv,nc,extra=0;void* s;vector<int>E;ofstream cuts;vector<char> F;vector<int> verts,mins;vector<vector<char>> H;
 long long total[5]={};int each[5]={};bool use_triples=true,use_meet=true,use_boundary=true;int limitsec=0;chrono::steady_clock::time_point start;
 Engine(int dim,string base,string out,int seed,int sec):d(dim),n(1<<d),D(n-1),s(ccadical_init()),E(n*n),cuts(out),F(n),H(d,vector<char>(n)),limitsec(sec),start(chrono::steady_clock::now()){
  ccadical_set_option(s,"quiet",1);ccadical_set_option(s,"seed",seed);ccadical_set_option(s,"checkwitness",1);
  ifstream f(base);string p,cnf;f>>p>>cnf>>nv>>nc;if(p!="p"||cnf!="cnf")throw runtime_error("DIMACS header");int x,count=0;while(f>>x){ccadical_add(s,x);if(!x)count++;}if(count!=nc)throw runtime_error("DIMACS count");
  int q=n+d*n/2;for(int a=0;a<n;a++)for(int b:subs(D^a))E[a*n+b]=++q;
  if(q>nv){cerr<<"small/trivial base\n";}else for(int v=1;v<=n+d*n/2;v++)ccadical_freeze(s,v);
  ccadical_set_terminate(s,this,[](void*e){auto*p=(Engine*)e;return p->limitsec>0&&chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-p->start).count()>=p->limitsec?1:0;});
 }
 ~Engine(){ccadical_release(s);}
 int v(int x){return x+1;} int h(int i,int x){return n+i*(n/2)+((x>>(i+1))<<i)+(x&((1<<i)-1))+1;} int e(int a,int b){int q=E[a*n+b];if(a&b||q<=0||q>nv)throw runtime_error("E key");return q;}
 bool absent(int a,int b){return ccadical_val(s,e(a,b))>0;}
 void add(vector<int> c,int kind){for(int x:c){ccadical_add(s,x);cuts<<x<<' ';}ccadical_add(s,0);cuts<<"0\n";extra++;each[kind]++;total[kind]++;}
 void model(){verts.clear();mins.clear();for(int x=0;x<n;x++){F[x]=ccadical_val(s,v(x))>0;if(F[x])verts.push_back(x);}for(int i=0;i<d;i++)for(int x=0;x<n;x++)H[i][x]=(!(x&(1<<i))&&F[x]&&F[x|(1<<i)]);for(int x:verts){bool min=true;for(int a:subs(x))if(a!=x&&F[a]){min=false;break;}if(min)mins.push_back(x);}}
 void firststeps(){
  for(int x:verts){int available=0;for(int i=0;i<d;i++)if(F[x^(1<<i)])available|=1<<i;for(int z:subs(D^available)){if(!z)continue;int y=x^z;if(!F[y])continue;vector<int>cl={-v(x),-v(y)};for(int b=z;b;b-=lb(b))cl.push_back(v(x^lb(b)));add(cl,0);}}
  for(int i=0;i<d;i++){int b=1<<i,U=D^b;for(int x:subs(U)){if(!H[i][x])continue;int avail=0;for(int j=0;j<d;j++)if(j!=i&&H[i][x^(1<<j)])avail|=1<<j;for(int z:subs(U^avail)){if(!z)continue;int y=x^z;if(!H[i][y])continue;vector<int>cl={-h(i,x),-h(i,y)};for(int p=z;p;p-=lb(p))cl.push_back(h(i,x^lb(p)));add(cl,0);}}}
 }
 // Store E truth values before adding any clauses (CaDiCaL leaves SAT state on add).
 vector<char> EA;
 bool A(int a,int b){return EA[a*n+b];}
 void saveE(){EA.assign(n*n,0);for(int a=0;a<n;a++)for(int b:subs(D^a))EA[a*n+b]=absent(a,b);}
 void meet(){
  for(size_t i=0;i<verts.size();i++)for(size_t j=i+1;j<verts.size();j++){
   int x=verts[i],y=verts[j],m=x&y;if(F[m])continue;
   if(!A(0,D^m))add({-v(x),-v(y),v(m),e(0,D^m)},1);
   for(int z=D^(x|y);z;z-=lb(z)){int b=lb(z);if(!A(b,D^(m|b)))add({-v(x),-v(y),v(m),e(b,D^(m|b))},1);}
  }
 }
 void boundary(){
  for(int i=0;i<d;i++){int b=1<<i,U=D^b;for(int x:subs(U)){if(!H[i][x])continue;for(int delta:subs(U^x)){if(pc(delta)<2)continue;int y=x|delta;if(!H[i][y])continue;for(int t:subs(delta)){if(!t||t==delta)continue;int z=x|t;if(F[z|b]&&!H[i][z])add({-h(i,x),-h(i,y),-v(z|b),h(i,z)},2);}}}}
 }
 void triples(){
  for(size_t i=0;i<mins.size();i++)for(size_t j=i+1;j<mins.size();j++)for(size_t k=j+1;k<mins.size();k++){
   int x=mins[i],y=mins[j],z=mins[k],C=x&y&z,U=x|y|z;
   int px=x&~(y|z),py=y&~(x|z),pz=z&~(x|y);if(!px||!py||!pz)continue;
   int m=pc(U^C)-3,dbl=pc(((x&y)|(x&z)|(y&z))^C);
   bool bad=pc(x^C)==1||pc(y^C)==1||pc(z^C)==1||(m<=6&&dbl<2);
   // Repeated normalized contexts with fewer than two losses or one gain.
   // Equal outside contexts imply symmetric differences are only private tags.
   for(int a=px;a;a-=lb(a))for(int b=py;b;b-=lb(b))for(int c=pz;c;c-=lb(c)){
    int P=lb(a)|lb(b)|lb(c),X=x^lb(a),Y=y^lb(b),Z=z^lb(c);
    bool rep=(X==Y&&(pc(X&~Z)<2||pc(Z&~X)<1))||(X==Z&&(pc(X&~Y)<2||pc(Y&~X)<1))||(Y==Z&&(pc(Y&~X)<2||pc(X&~Y)<1));
    if((bad||rep)&&A(C,(D^U)|P))add({-v(x),-v(y),-v(z),-e(C,(D^U)|P)},3);
   }
   bool clean=true;for(int t:verts)if(!(t&~U)&&(t&x)!=x&&(t&y)!=y&&(t&z)!=z){clean=false;break;}
   if(clean){vector<int>cl={-v(x),-v(y),-v(z)};for(int t:subs(U))if((t&x)!=x&&(t&y)!=y&&(t&z)!=z)cl.push_back(v(t));add(cl,3);}
  }
 }
 using Sig=array<int,16>;
 Sig signature(array<int,4> X,int remove_single){Sig s{};for(int b=1;b<n;b<<=1){int v=0;for(int i=0;i<4;i++)if(X[i]&b)v|=1<<i;if(v&&v!=15)s[v]++;}if(remove_single)for(int i=0;i<4;i++)s[1<<i]--;return s;}
 set<Sig> patterns(){set<Sig> r;for(array<int,4> p: {array<int,4>{3,5,10,12},{3,3,12,12},{7,13,6,8},{3,3,28,28},{11,21,6,24},{1,22,26,28},{27,21,6,24}}){sort(p.begin(),p.end());do{r.insert(signature(p,0));}while(next_permutation(p.begin(),p.end()));}return r;}
 void fours(){auto pats=patterns();for(size_t i=0;i<mins.size();i++)for(size_t j=i+1;j<mins.size();j++)for(size_t k=j+1;k<mins.size();k++)for(size_t l=k+1;l<mins.size();l++){
  array<int,4>x={mins[i],mins[j],mins[k],mins[l]},p{};int U=x[0]|x[1]|x[2]|x[3],C=x[0]&x[1]&x[2]&x[3];bool good=true;for(int a=0;a<4;a++){p[a]=x[a];for(int b=0;b<4;b++)if(a!=b)p[a]&=~x[b];if(!p[a])good=false;}if(!good||!pats.count(signature(x,1)))continue;
  for(int a=p[0];a;a-=lb(a))for(int b=p[1];b;b-=lb(b))for(int c=p[2];c;c-=lb(c))for(int t=p[3];t;t-=lb(t)){int P=lb(a)|lb(b)|lb(c)|lb(t);if(A(C,(D^U)|P))add({-v(x[0]),-v(x[1]),-v(x[2]),-v(x[3]),-e(C,(D^U)|P)},4);}
 }}
 int run(){int iter=0,st=0;for(;;){st=ccadical_solve(s);if(st!=10)break;model();saveE();int old=extra;fill(begin(each),end(each),0);firststeps();if(use_meet)meet();if(use_boundary)boundary();if(use_triples){triples();fours();}cuts.flush();cout<<"iter "<<++iter<<" verts "<<verts.size()<<" minima "<<mins.size()<<" cuts ";for(int t:each)cout<<t<<' ';cout<<" total "<<extra<<" sec "<<chrono::duration_cast<chrono::seconds>(chrono::steady_clock::now()-start).count()<<endl;if(extra==old){cout<<"WITNESS";for(int x:verts)cout<<' '<<x;cout<<endl;break;}}
 cout<<"STATUS "<<st<<" extra "<<extra<<" totals";for(auto t:total)cout<<' '<<t;cout<<endl;return st;}
};
int main(int argc,char**argv){if(argc<5){cerr<<"usage d base.cnf cuts seed [seconds]\n";return 1;}Engine e(stoi(argv[1]),argv[2],argv[3],stoi(argv[4]),argc>5?stoi(argv[5]):0);return e.run();}
