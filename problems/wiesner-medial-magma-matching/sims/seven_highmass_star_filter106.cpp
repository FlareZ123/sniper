#include <array>
#include <iostream>
#include <algorithm>
#include <vector>
#include <map>
using namespace std; using A=array<int,7>;using Mat=array<A,7>;
int C(int x){return x*(x-1)/2;}
int ov(const A&a,const A&b){int s=0;for(int z=0;z<7;z++)s+=min(a[z],b[z]);return s;}
Mat g,G; A H; int M;bool alloc(int b,A &u,int disc){
 if(b==7){int w=0,mx=0;for(int x:u){w+=C(x);mx=max(mx,x);}return M-disc+w-(mx-1)<=307;}
 for(int z=0;z<7;z++)if(u[z]&&g[b][z]){u[z]--;bool p=alloc(b+1,u,disc+g[b][z]-1);u[z]++;if(p)return true;}
 return false;
}
vector<A> hist[7];
void gen(int z,int rem,A &h,int star){if(z==7){if(rem==0)hist[star].push_back(h);return;}for(int x=0;x<=rem;x++){h[z]=x;gen(z+1,rem-x,h,star);}}
bool valid(const A&h,bool deletion){for(int b=0;b<7;b++)if(ov(h,G[b])>9||ov(h,g[b])==0)return false;A u=h;return !deletion||alloc(0,u,0);}
int main(){for(int s=3;s<=5;s++){A h{};h[0]=s;gen(1,19-s,h,s);}map<int,array<long long,7>> count;int E;long long n=0;
 while(cin>>E){for(auto&r:g)for(int &x:r)if(!(cin>>x))return 2;G=g;M=0;for(int b=0;b<7;b++){G[b][0]+=7;for(int x:g[b])M+=C(x);}int maxstar=2,cap=2;for(int s=5;s>=3;s--){bool pass=false,delpass=false;for(auto&h:hist[s])if(valid(h,false)){pass=true;if(valid(h,true)){delpass=true;break;}}
 if(pass)cap=max(cap,s);if(delpass)maxstar=max(maxstar,s);if(maxstar>=s&&cap>=s)break;}
 count[E][maxstar]++;if(cap>maxstar)count[E][6]++;n++;if(n%1000==0){cerr<<"n="<<n;for(auto&[e,k]:count){cerr<<" E="<<e;for(int s=2;s<=6;s++)cerr<<' '<<k[s];}cerr<<endl;}
 }
 for(auto&[e,k]:count){cout<<"E="<<e;for(int s=2;s<=6;s++)cout<<' '<<k[s];cout<<endl;}
}
