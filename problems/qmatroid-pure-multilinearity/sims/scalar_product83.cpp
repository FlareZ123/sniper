// Exhaustive binary GF(256) 4-space x 3-space product rank boundary.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using B=array<int,8>;
int m[256][256];
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&256)a^=0x11b;}return c;}
bool add(B &b,int x){for(int i=7;i>=0;i--)if(x>>i&1){if(b[i])x^=b[i];else{b[i]=x;return true;}}return false;}
int dim(B b){int r=0;for(int x:b)r+=x!=0;return r;}
int power(int x,int n){int y=1;while(n){if(n&1)y=m[y][x];x=m[x][x];n>>=1;}return y;}
void spaces(int n,int k,int lo,vector<int>&v,vector<vector<int>>&out){if(!k){out.push_back(v);return;}for(int p=lo;p<=n-k;p++){bool ok=true;for(int x:v)if(x>>p&1){ok=false;break;}if(!ok)continue;for(int a=0;a<(1<<(n-1-p));a++){v.push_back((1<<p)|(a<<(p+1)));spaces(n,k-1,p+1,v,out);v.pop_back();}}}
B basis(const vector<int>&v){B b{};for(int x:v)assert(add(b,x));return b;}
int extend(B &b,const vector<int>&p,int u){for(int x:p)add(b,m[u][x]);return dim(b);}
int main(){for(int a=0;a<256;a++)for(int b=0;b<256;b++)m[a][b]=mul(a,b);for(int a=1;a<256;a++)assert(power(a,255)==1);vector<vector<int>> ps;vector<int> tmp;spaces(7,3,0,tmp,ps);assert(ps.size()==11811);array<int,16> st{};uint64_t cases=0,low4=0,low5=0,pairs=0;int special=0;for(auto p:ps){for(int &x:p)x<<=1;p.push_back(1);B b=basis(p);vector<int> high;int stabilizer=0;for(int u=1;u<256;u++){B c=b;int d=extend(c,p,u);if(d==4)stabilizer++;if(u>1&&d<=5)high.push_back(u);}assert(stabilizer==1||stabilizer==3||stabilizer==15);st[stabilizer]++;uint64_t r4=0,r5=0;for(int u:high){B c=b;extend(c,p,u);for(int v:high){if(v==u||v==(u^1))continue;pairs++;B d=c;int k=extend(d,p,v);r4+=k==4;r5+=k==5;}}assert(r4%24==0&&r5%24==0);if(r4||r5){special++;assert(stabilizer==15&&r4==24*7&&r5==0);for(int x:p)assert(power(x,16)==x);}low4+=r4/24;low5+=r5/24;cases++;}assert(cases==11811&&special==1&&low4==7&&low5==0);cout<<"P through 1: "<<cases<<" stabilizer sizes 1,3,15: "<<st[1]<<' '<<st[3]<<' '<<st[15]<<" high ordered pair tests: "<<pairs<<"\n";cout<<"normalized (P,U) dim(PU)=4: "<<low4<<", =5: "<<low5<<" (all others >=6)\n";vector<vector<int>> us;spaces(8,3,0,tmp,us);assert(us.size()==97155);for(int tag=0;tag<3;tag++){vector<int> p;if(tag==0)p={1,2,4,8};if(tag==1){B b{};for(int i=1;i<256;i++)if(power(i,16)==i&&add(b,i))p.push_back(i);}if(tag==2){int a=0;for(int i=2;i<256;i++)if(power(i,4)==i){a=i;break;}assert(a);p={1,a,2,m[2][a]};}assert(p.size()==4);B b=basis(p);array<int,9> hist{};for(auto u:us){B c{};for(int x:u)extend(c,p,x);hist[dim(c)]++;}cout<<"example "<<tag<<" P";for(int x:p)cout<<' '<<x;cout<<" product dims 4..8:";for(int i=4;i<=8;i++)cout<<' '<<hist[i];cout<<'\n';if(tag!=1)assert(hist[4]==0&&hist[5]==0);else assert(hist[4]==255&&hist[5]==0);}cout<<"PASS\n";}
