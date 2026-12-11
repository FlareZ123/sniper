// Literal orbit-edge certificate generator for weighted pairings.
// Content vertices are ranked among weak compositions (stars and bars).
#include <algorithm>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <stdexcept>
#include <vector>
using namespace std;using U=uint64_t;using Big=boost::multiprecision::cpp_int;
U chooseU(int n,int r){if(r<0||r>n)return 0;r=min(r,n-r);U z=1;for(int i=1;i<=r;i++){unsigned __int128 v=(unsigned __int128)z*(n-r+i);z=(U)(v/i);}return z;}
U rankContent(const vector<int>&x){U z=0;int c=0;for(int i=0;i+1<(int)x.size();i++){c+=x[i];z+=chooseU(c+i,i+1);}return z;}
struct DSU{vector<int>p;vector<unsigned char>rank;DSU(U n):p((size_t)n),rank((size_t)n){iota(p.begin(),p.end(),0);}int root(int x){while(x!=p[x]){p[x]=p[p[x]];x=p[x];}return x;}bool join(U a,U b){int x=root((int)a),y=root((int)b);if(x==y)return false;if(rank[x]<rank[y])swap(x,y);p[y]=x;if(rank[x]==rank[y])++rank[x];return true;}};
struct Alloc{vector<int>q;Big code;};
struct Group{int a,b,c;Big off;vector<Alloc>alloc;};
void genSorted(int left,int k,int pos,int lo,vector<int>&x,vector<U>&out){if(pos==k-1){if(left>=lo){x[pos]=left;out.push_back(rankContent(x));}return;}for(int v=lo;v*(k-pos)<=left;v++){x[pos]=v;genSorted(left-v,k,pos+1,v,x,out);}}
void genAlloc(int left,int k,int pos,int assigned,Big digitcode,const vector<Big>&pows,vector<int>&q,Group&g){if(pos==k-1){q[pos]=left;for(int j=assigned;j<g.c;j++)digitcode+=Big(pos)*pows[j];g.alloc.push_back({q,digitcode*g.off});return;}Big acc=digitcode;for(int v=0;v<=left;v++){q[pos]=v;genAlloc(left-v,k,pos+1,assigned+v,acc,pows,q,g);if(v<left)acc+=Big(pos)*pows[assigned+v];}}
struct Test{
 int k,N;U W;vector<U>reps;vector<Group>groups;DSU d;vector<Big>cert;U leaves=0;bool finished=false;
 Test(int K,const array<int,16>&mat):k(K),N(0),W(1),d(0){
  for(int j=0;j<16;j++)N+=(j/4+1)*mat[j];W=chooseU(N+k-1,k-1);if(2*W>U(numeric_limits<int>::max()))throw runtime_error("composition rank space too large");d=DSU(2*W);
  vector<int>x(k);genSorted(N,k,0,0,x,reps);
  Big off=1;
  for(int j=0;j<16;j++)if(mat[j]){Group g={j/4+1,j%4+1,mat[j],off,{}};vector<Big>pows(g.c+1,1);vector<int>q(k);for(int i=1;i<=g.c;i++)pows[i]=pows[i-1]*k;genAlloc(g.c,k,0,0,0,pows,q,g);off*=pows[g.c];groups.push_back(move(g));}
  stable_sort(groups.begin(),groups.end(),[](auto&a,auto&b){return a.alloc.size()>b.alloc.size();});
 }
 bool all(){for(U x:reps)if(d.root((int)x)!=d.root((int)(x+W)))return false;return true;}
 void addOrbit(const vector<int>&x,const vector<int>&y,const Big&code){U l=rankContent(x),r=rankContent(y);if(d.root((int)l)==d.root((int)(r+W)))return;vector<pair<int,int>>v(k);for(int i=0;i<k;i++)v[i]={x[i],y[i]};sort(v.begin(),v.end());do{vector<int>a(k),b(k);for(int i=0;i<k;i++){a[i]=v[i].first;b[i]=v[i].second;}d.join(rankContent(a),rankContent(b)+W);}while(next_permutation(v.begin(),v.end()));cert.push_back(code);}
 void dfs(int i,vector<int>&x,vector<int>&y,const Big&code,unsigned ties){if(finished)return;if(i==(int)groups.size()){addOrbit(x,y,code);++leaves;if(leaves%256==0&&all())finished=true;return;}auto&g=groups[i];for(auto&e:g.alloc){unsigned nt=ties;bool ok=true;for(int j=0;j<k-1;j++)if(ties>>j&1){if(e.q[j]>e.q[j+1]){ok=false;break;}if(e.q[j]<e.q[j+1])nt&=~(1u<<j);}if(!ok)continue;for(int j=0;j<k;j++){x[j]+=g.a*e.q[j];y[j]+=g.b*e.q[j];}dfs(i+1,x,y,code+e.code,nt);for(int j=0;j<k;j++){x[j]-=g.a*e.q[j];y[j]-=g.b*e.q[j];}if(finished)return;}}
 void print(){vector<int>x(k),y(k);dfs(0,x,y,Big(0),(1u<<(k-1))-1);if(!all()){cout<<"null\n"<<flush;return;}cout<<"[";for(size_t i=0;i<cert.size();i++){if(i)cout<<",";cout<<cert[i];}cout<<"]\n"<<flush;}
};
int main(int argc,char**argv){if(argc!=2)return 2;int k=stoi(argv[1]);if(k<2||k>8)return 2;array<int,16>M;while(cin>>M[0]){for(int j=1;j<16;j++)if(!(cin>>M[j]))return 2;try{Test t(k,M);t.print();}catch(const exception&e){cerr<<e.what()<<"\n";return 3;}}}
