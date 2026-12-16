// Exact finite base for the three-support theorem. Build: g++ -O3 -std=c++17 this.cpp -o check
#include <iostream>
#include <vector>
using namespace std; using ll=long long;
ll F(ll s){return s<=1?2*s-3:s/2-s%2;}
ll debt(int d,ll t){while(d--)t=F(t);return -t;}
// cut between cut and cut+1. x and y are opposite seam move counts.
bool tree(const vector<ll>&c,int cut,ll x=0,ll y=0){
 int N=c.size();vector<ll>a(N),l(N),r(N);
 for(int i=0;i<N;i++)a[i]=c[(cut+1+i)%N];
 a[0]+=x-2*y;a[N-1]+=y-2*x;
 bool seen=x+y>0;ll m=0;
 for(int i=0;i<N;i++){l[i]=m;seen|=a[i]!=0;if(seen)m=F(a[i]+m);}
 seen=x+y>0;m=0;
 for(int i=N-1;i>=0;i--){r[i]=m;seen|=a[i]!=0;if(seen)m=F(a[i]+m);}
 for(int i=0;i<N;i++)if(a[i]+l[i]+r[i]>0)return true;
 return false;
}
int main(){
 for(int n=3;n<=9;n++){
  int N=2*n+1,B=1<<n,T=5*B/2-3;ll trials=0,cheap=0,path=0,seam=0;
  vector<vector<ll>>D(n+1,vector<ll>(T+3));
  for(int d=1;d<=n;d++)for(int t=1;t<=T+2;t++)D[d][t]=debt(d,t);
  for(int a=1;a<=n;a++)for(int b=1;b<=n;b++){
   int c=N-a-b;if(c<1||c>n)continue;
   for(int t=T;t<=T+2;t++)for(int z=1;3*z<=t;z++)for(int y=z;2*y+z<=t;y++){
    int x=t-y-z;trials++;
    if(x>D[a][y]+D[b][z]||y>D[a][x]+D[c][z]||z>D[b][x]+D[c][y]){cheap++;continue;}
    vector<ll>v(N);v[0]=x;v[a]=y;v[N-b]=z;bool ok=false;
    for(int k=0;k<N;k++)if(tree(v,k)){ok=true;break;}
    if(ok){path++;continue;}
    for(int k=0;k<N&&!ok;k++)if(tree(v,k,1,0)||tree(v,k,0,1))ok=true;
    if(!ok){cerr<<"FAIL "<<n<<" "<<a<<" "<<b<<" "<<x<<" "<<y<<" "<<z<<"\n";return 1;}
    seam++;cerr<<"seam "<<n<<" gaps "<<a<<","<<b<<","<<c<<" piles "<<x<<","<<y<<","<<z<<"\n";
   }
  }
  cout<<n<<" "<<trials<<" "<<cheap<<" "<<path<<" "<<seam<<" PASS\n";
 }
}
