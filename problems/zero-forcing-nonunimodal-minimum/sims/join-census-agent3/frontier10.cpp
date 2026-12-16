#define main census_main
#include "census.cpp"
#undef main
#include <map>
long long comb(int n,int k){if(k<0||k>n)return 0;long long a=1;for(int i=1;i<=k;i++)a=a*(n+1-i)/i;return a;}
long long kk(int m,int j){long long ans=0;for(int k=j;k>0&&m;k--){int a=k;while(comb(a+1,k)<=m)a++;m-=comb(a,k);ans+=comb(a,k+1);}return ans;}
struct Case{int n,i,j;vector<int>mx;Case(int n,int i,int j):n(n),i(i),j(j),mx(2*comb(n,j)+2*comb(n,i)+10,-1000000){}int shift()const{return comb(n,j)+comb(n,i)+5;}};
int main(int argc,char**argv){auto v=readcodes("g10.bin");size_t start=stoull(argv[1]),end=min<size_t>(v.size(),stoull(argv[2]));vector<Case> c;for(int n=11;n<=16;n++)for(int j=3;2*j+1<n;j++){int T=0;while(kk(T,j)<=T)T++;for(int i=1;i<j;i++)if(comb(n,i)>T)c.emplace_back(n,i,j);}size_t conn=0;for(size_t k=start;k<end;k++){auto g=decode(v[k],10);if(!connected(g))continue;conn++;auto p=prof(g);for(auto&c:c){auto F=[&](int k){return k>=3?p.v[k]+(c.n-10)*p.v[MAX+k]:k==2?p.v[2]-45:0;};int x=F(c.i)-F(c.j),y=F(c.j+1)-F(c.j);int ix=x+c.shift();assert(ix>=0&&ix<(int)c.mx.size());c.mx[ix]=max(c.mx[ix],y);}}ofstream out(argv[3]);for(auto&c:c){int y=-1000000;for(int i=(int)c.mx.size()-1;i>=0;i--)if(c.mx[i]>y){y=c.mx[i];out<<c.n<<' '<<c.i<<' '<<c.j<<' '<<i-c.shift()<<' '<<y<<'\n';}}cout<<start<<" "<<end<<" connected="<<conn<<"\n";}
