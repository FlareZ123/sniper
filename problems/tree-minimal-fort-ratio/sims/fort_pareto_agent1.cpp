#include <bits/stdc++.h>
using namespace std;
using U=unsigned __int128; using V=array<U,4>;
string str(U n){if(!n)return "0";string s;while(n){s+=char('0'+n%10);n/=10;}reverse(s.begin(),s.end());return s;}
U add(U a,U b){U c=a+b;if(c<a)throw overflow_error("add");return c;}
U mul(U a,U b){if(b&&a>~U(0)/b)throw overflow_error("mul");return a*b;}
vector<V> prune(vector<V> a){sort(a.begin(),a.end(),greater<V>());a.erase(unique(a.begin(),a.end()),a.end());vector<V> ans;for(auto v:a){bool bad=false;for(auto u:ans){if(u[1]>=v[1]&&u[2]>=v[2]&&u[3]>=v[3]){bad=true;break;}}if(!bad)ans.push_back(v);}return ans;}
V combine(V f,V t){return {mul(f[0],t[2]),add(mul(f[1],t[2]),mul(f[0],t[1])),add(f[2],t[0]),add(add(f[3],t[3]),mul(f[2],t[0]))};}
V one(V x){return {x[2],x[1],x[0],x[3]};}
V root(V x){return {add(x[0],x[1]),x[0],x[2],x[3]};}
V unary(V x){return {add(x[1],x[2]),x[2],x[0],x[3]};}
void save(const string &fn,int n,const vector<vector<V>>&F,const vector<vector<V>>&T,const vector<vector<V>>&B,V path){ofstream o(fn,ios::binary);o.write((char*)&n,sizeof(n));o.write((char*)&path,sizeof(path));for(auto p:{&F,&T,&B})for(int i=0;i<=n;i++){size_t z=(*p)[i].size();o.write((char*)&z,sizeof(z));o.write((char*)(*p)[i].data(),z*sizeof(V));}if(!o)throw runtime_error("save failed");}
int load(const string &fn,vector<vector<V>>&F,vector<vector<V>>&T,vector<vector<V>>&B,V &path){ifstream o(fn,ios::binary);if(!o)return 0;int n;o.read((char*)&n,sizeof(n));o.read((char*)&path,sizeof(path));if(n<1||n>=int(F.size()))throw runtime_error("invalid n");for(auto p:{&F,&T,&B})for(int i=0;i<=n;i++){size_t z;o.read((char*)&z,sizeof(z));if(z>10000000)throw runtime_error("bad size");(*p)[i].resize(z);o.read((char*)(*p)[i].data(),z*sizeof(V));}if(!o)throw runtime_error("load failed");return n;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):100;string fn=argc>2?argv[2]:"";vector<vector<V>>F(N+1),T(N+1),B(N+1);V path={1,1,0,0};F[0]={{1,0,0,0}};T[1]={path};F[1]={one(path)};int first=1;if(!fn.empty())first=max(1,load(fn,F,T,B,path));
 for(int n=first+1;n<=N;n++){
  int m=n-1;vector<V> ff;size_t raw=0;for(int k=1;k<=m/2;k++){auto f=ff;f.reserve(ff.size()+F[m-k].size()*T[k].size());for(V x:F[m-k])for(V y:T[k])f.push_back(combine(x,y));raw+=F[m-k].size()*T[k].size();ff=prune(move(f));}
  vector<V> b;for(V x:ff)b.push_back(root(x));for(V x:B[n-1])b.push_back(unary(x));B[n]=prune(move(b));
  path=unary(path);vector<V> t=B[n];t.push_back(path);T[n]=prune(move(t));
  for(V x:T[m])ff.push_back(one(x));F[m]=prune(move(ff));
  // F[n] must be available to next loop for m-k<=n-1 only; build only when needed at next step.
  U maxf=0,maxnon=0;for(V x:T[n])maxf=max(maxf,add(x[0],x[3]));for(V x:B[n-1])maxnon=max(maxnon,add(add(x[1],x[2]),x[3]));if(maxf!=max(path[0],maxnon))throw runtime_error("root-leaf mismatch");
  if(n<=18 && n>=3 && maxf!=U(n-1)*(n-2)/2) throw runtime_error("star mismatch");
  if((19<=n&&n<=76)||n==80||n==81){U v=0;for(int k=2;k<n;k++){int a=(n-1-k)/k,j=(n-1-k)%k;if(a<2)continue;U prod=1;for(int i=0;i<k;i++)prod=mul(prod,U(a+(i<j)));U val=add(prod,U(k-j)*a*(a-1)/2+U(j)*a*(a+1)/2);v=max(v,val);}if(v!=maxf||maxnon<=path[0])throw runtime_error("balanced family mismatch");}
  if((77<=n&&n<=79)||(82<=n&&n<=95))if(maxnon>=path[0])throw runtime_error("path not strict");
  cout<<n<<","<<str(maxf)<<","<<str(path[0])<<","<<str(maxnon)<<","<<raw<<","<<F[m].size()<<","<<T[n].size()<<","<<B[n].size()<<endl;
  if(!fn.empty())save(fn,n,F,T,B,path);
 }
}
