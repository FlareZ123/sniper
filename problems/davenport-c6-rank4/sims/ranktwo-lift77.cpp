#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <string>
#include <cassert>
#include <cstdint>
#include <chrono>
#include <functional>
using namespace std;
using Mask=uint32_t;using Dom=array<Mask,12>;using Sums=array<Mask,400>;using U=array<int,12>;
const Mask FULL=(1u<<25)-1;int addv[25][25],mulv[5][25],ga[400][400],inv[]={0,1,3,2,4};Mask shiftmask[25][4][256],scalemask[5][4][256];
int mod(int x){return (x%5+5)%5;}int det(int a,int b){return mod(a/5*(b%5)-a%5*(b/5));}
void prep(){for(int a=0;a<25;a++){for(int k=0;k<5;k++)mulv[k][a]=5*(a/5*k%5)+a%5*k%5;for(int b=0;b<25;b++)addv[a][b]=5*((a/5+b/5)%5)+(a%5+b%5)%5;}for(int a=0;a<400;a++)for(int b=0;b<400;b++)ga[a][b]=25*((a/25)^(b/25))+addv[a%25][b%25];for(int c=0;c<25;c++)for(int j=0;j<4;j++)for(int n=0;n<256;n++){Mask s=0;for(int k=0;k<8&&8*j+k<25;k++)if(n>>k&1)s|=1u<<addv[8*j+k][c];shiftmask[c][j][n]=s;}for(int c=1;c<5;c++)for(int j=0;j<4;j++)for(int n=0;n<256;n++){Mask s=0;for(int k=0;k<8&&8*j+k<25;k++)if(n>>k&1)s|=1u<<mulv[c][8*j+k];scalemask[c][j][n]=s;}}
inline Mask trans(Mask x,int c){if(!x||!c||x==FULL)return x;auto&t=shiftmask[c];return t[0][x&255]|t[1][x>>8&255]|t[2][x>>16&255]|t[3][x>>24];}
inline Mask scale(Mask x,int c){if(!x||c==1||x==FULL)return x;auto&t=scalemask[c];return t[0][x&255]|t[1][x>>8&255]|t[2][x>>16&255]|t[3][x>>24];}
U m,h,cnt,w;int q[12][8],negq[12][8],active,order[12];long long nodes,tries,bases,rejectdom,complete;int id0;
Mask domain(const Sums&S,int i,Mask D){for(int r=1;r<=cnt[i];r++){Mask v=S[negq[i][r]];if(r%5==0){if(v&1)return 0;continue;}D&=~scale(v,5-inv[r%5]);if(!D)return 0;}return D;}
void extend(const Sums&S,Sums&T,int i,int z){T=S;for(int r=1;r<=cnt[i];r++){auto*a=ga[q[i][r]];int v=mulv[r%5][z];for(int j=0;j<400;j++)if(S[j])T[a[j]]|=trans(S[j],v);}}
// In a genuine candidate the odd labels are nonzero and no two majority labels are negatives.
// This extra condition follows from the majority affine-cubic equation; pure zero-sum search is otherwise sufficient.
Mask proportional(int i,Mask d,int assigned){for(int j=assigned;j;j&=j-1){int k=__builtin_ctz(j);if(h[i]==mulv[4][h[k]])d&=~(1u<<mulv[4][w[k]]);if(i/4==k/4){for(int t=2;t<=3;t++)if(h[i]==mulv[t][h[k]])d&=~(1u<<mulv[t][w[k]]);}}return d;}
void printsol(){cout<<"SOLUTION "<<id0<<' ';for(int x:m)cout<<x;for(int i=0;i<12;i++)cout<<' '<<h[i]*25+w[i];cout<<endl;}
bool dfs(const Sums&S,const Dom&D,int todo){nodes++;if(!todo){complete++;printsol();return true;}int i=-1,best=26;for(int j=0;j<12;j++)if(todo>>order[j]&1){int k=order[j],p=__builtin_popcount(D[k]);if(p<best){best=p;i=k;if(best<=1)break;}}if(!best)return false;int rest=todo^(1<<i);for(Mask v=D[i];v;v&=v-1){int z=__builtin_ctz(v);tries++;w[i]=z;Sums T;extend(S,T,i,z);Dom E=D;bool ok=true;for(int j=rest;j;j&=j-1){int k=__builtin_ctz(j);E[k]=domain(T,k,E[k]);if(h[k]==mulv[4][h[i]])E[k]&=~(1u<<mulv[4][z]);if(k/4==i/4)for(int t=2;t<=3;t++)if(h[k]==mulv[t][h[i]])E[k]&=~(1u<<mulv[t][z]);if(!E[k]){ok=false;rejectdom++;break;}}if(ok&&dfs(T,E,rest))return true;}return false;}
void runBasis(Dom D){bases++;Sums S{};S[0]=1;for(int i=0;i<12;i++){D[i]=domain(S,i,D[i]);if(!D[i])return;}dfs(S,D,4095);}
void run(){active=0;for(int i=0;i<12;i++){cnt[i]=2*m[i]+1-(i==0);if(m[i])active|=1<<i;order[i]=i;int a=(i+4)*25+h[i];q[i][0]=negq[i][0]=0;for(int r=1;r<=cnt[i];r++){q[i][r]=ga[q[i][r-1]][a];negq[i][r]=(q[i][r]/25)*25+mulv[4][q[i][r]%25];}}sort(order,order+12,[](int i,int j){return cnt[i]==cnt[j]?i<j:cnt[i]>cnt[j];});int a=-1,b=-1;for(int i:order)if(active>>i&1){if(a<0&&h[i])a=i;else if(a>=0&&det(h[a],h[i])){b=i;break;}}if(b<0)return; // active majority labels must span V
 vector<int>act;for(int i:order)if((active>>i&1)&&i!=a&&i!=b)act.push_back(i);Dom D;D.fill(FULL);for(int i=0;i<12;i++)if(!h[i])D[i]&=~1u;D[a]=D[b]=1;
 // First nonzero kernel lift, then first independent kernel lift.
 for(int x=0;x<(int)act.size();x++)for(int y=x+1;y<(int)act.size();y++){Dom E=D;for(int j=0;j<x;j++)E[act[j]]&=1;E[act[x]]&=1u<<5;for(int j=x+1;j<y;j++)E[act[j]]&=(1u|1u<<5|1u<<10|1u<<15|1u<<20);E[act[y]]&=1u<<1;bool ok=true;for(Mask v:E)if(!v){ok=false;break;}if(ok)runBasis(E);if(complete)return;}}
int main(int argc,char**argv){prep();assert(argc>=2);ifstream in(argv[1]);int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):1000000000;int id,f,n;string s,ids;long long allnodes=0,alltries=0,allbases=0,ncases=0;auto begin=chrono::steady_clock::now();while(in>>id>>f>>s){for(int&v:h)in>>v;in>>n>>ids;if(id<lo||id>=hi)continue;id0=id;for(int i=0;i<12;i++)m[i]=s[i]-'0';nodes=tries=bases=rejectdom=complete=0;auto start=chrono::steady_clock::now();run();double sec=chrono::duration<double>(chrono::steady_clock::now()-start).count();cout<<"DONE "<<id<<' '<<f<<" bases "<<bases<<" nodes "<<nodes<<" tries "<<tries<<" rejected "<<rejectdom<<" complete "<<complete<<" seconds "<<sec<<endl;allnodes+=nodes;alltries+=tries;allbases+=bases;ncases++;if(complete)break;}cerr<<"TOTAL cases "<<ncases<<" bases "<<allbases<<" nodes "<<allnodes<<" tries "<<alltries<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;}
