// Exact streaming verifier for positive-hint LRAT (RUP only).
// Usage: rupcheck input.cnf proof.lrat
#include <bits/stdc++.h>
using namespace std;
using I=int64_t;
int main(int argc,char**argv){
 if(argc!=3){cerr<<"usage: rupcheck file.cnf proof.lrat\n";return 1;}
 ifstream f(argv[1]);string p,t;int n;I m;f>>p>>t>>n>>m;assert(p=="p"&&t=="cnf"&&n>=0&&m>=0);vector<vector<int>> db(m+1);vector<char> alive(m+1,1);alive[0]=0;
 for(I i=1;i<=m;i++){int x;while(f>>x&&x){assert(x>=-n&&x<=n);db[i].push_back(x);}assert(f&&x==0);}assert(!(f>>t));
 ifstream g(argv[2]);string line;vector<int> as(n+1);vector<int> touched;I last=m,steps=0,deleted=0,hints=0;bool empty=false;
 while(getline(g,line)){
  if(line.empty())continue;istringstream s(line);I i;s>>i;assert(s&&i>=last);string x;s>>x;assert(s);
  if(x=="d"){I h;while(s>>h&&h){assert(h>0&&h<(I)db.size()&&alive[h]);alive[h]=0;vector<int>().swap(db[h]);deleted++;}assert(s&&h==0);assert(!(s>>x));continue;}
  assert(i>last);last=i;vector<int> c;int z=stoi(x);while(z){assert(z>=-n&&z<=n);c.push_back(z);assert(s>>z);}bool conflict=false;
  auto put=[&](int a){int v=abs(a),b=(a>0)?1:-1;if(as[v]==-b)conflict=true;else if(!as[v]){as[v]=b;touched.push_back(v);}};
  for(int a:c)put(-a);I h;while(s>>h&&h){assert(h>0&&h<(I)db.size()&&alive[h]);hints++;if(conflict)continue;int u=0;bool sat=false,multi=false;for(int a:db[h]){int v=as[abs(a)]*((a>0)?1:-1);if(v==1){sat=true;break;}if(!v){if(u&&u!=a)multi=true;u=a;}}if(sat)continue;assert(!multi);if(!u)conflict=true;else put(u);}assert(s&&h==0);assert(!(s>>x));assert(conflict);
  for(int v:touched)as[v]=0;touched.clear();if(i>=(I)db.size()){db.resize(i+1);alive.resize(i+1,0);}assert(!alive[i]);db[i]=move(c);alive[i]=1;steps++;
  if(db[i].empty()){empty=true;break;}
 }
 assert(empty);cout<<"PASS "<<steps<<" RUP additions "<<deleted<<" deletions "<<hints<<" hints "<<n<<" vars "<<m<<" initial clauses\n";
}
