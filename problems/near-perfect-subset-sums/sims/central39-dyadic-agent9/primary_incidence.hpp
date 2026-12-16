#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <map>
#include <cassert>
using namespace std;
using I=unsigned __int128;
const int R=39;
struct Result {bool ok;vector<int> labels,diagonal,solution;vector<vector<int>> inv;};
Result check(const vector<int>&n,int q,int dyad){
 int mod=16/dyad,mask=mod-1;vector<int>labels;for(int j=0;j<q;j++)if(n[j])labels.push_back(j);int k=labels.size();
 vector<vector<int>> F(R+1,vector<int>(q));F[0][0]=1;int z=0;for(int j:labels)for(int u=0;u<n[j];u++){z++;for(int s=min(R,z);s>=1;s--)for(int y=0;y<q;y++)F[s][y]=(F[s][y]+F[s-1][(y-j+q)%q])&15;}
 vector<vector<int>> D(q,vector<int>(k));for(int i=0;i<k;i++){int j=labels[i];vector<int> e=F[0],f(q);for(int s=1;s<R;s++){for(int y=0;y<q;y++)f[y]=(F[s][y]-e[(y-j+q)%q])&15;e.swap(f);}for(int y=0;y<q;y++)D[y][i]=e[(y-j+q)%q];}
 I N=1;for(int i=1;i<=R;i++)N=N*(78-i+1)/i;assert(N%q==0);vector<int>b(q);for(int y=0;y<q;y++){int v=int(N/q%16)*(y%dyad+(16-dyad)/2);for(int i=0;i<k;i++)v-=D[y][i]*(labels[i]%dyad)*n[labels[i]];v&=15;if(v%dyad)return {false};b[y]=v/dyad;for(int&i:D[y])i&=mask;}
 vector<vector<int>> inv(k,vector<int>(k));for(int i=0;i<k;i++)inv[i][i]=1;vector<int>diag;int t=0;for(;t<min(k,q);t++){
 int best=mod,ri=-1,ci=-1;for(int i=t;i<q;i++){for(int j=t;j<k;j++){int x=D[i][j];if(x && (x&-x)<best){best=x&-x;ri=i;ci=j;if(best==1)break;}}if(best==1)break;}if(ri<0)break;
 swap(D[t],D[ri]);swap(b[t],b[ri]);for(auto&row:D)swap(row[t],row[ci]);swap(inv[t],inv[ci]);
 int u=D[t][t]/best,v=1;while((u*v&mask)!=1)v+=2;for(int& x:D[t])x=x*v&mask;b[t]=b[t]*v&mask;
 if(b[t]%best)return {false};
 for(int i=t+1;i<q;i++){assert(D[i][t]%best==0);int a=D[i][t]/best;if(!a)continue;for(int j=t;j<k;j++)D[i][j]=(D[i][j]-a*D[t][j])&mask;b[i]=(b[i]-a*b[t])&mask;}
 for(int j=t+1;j<k;j++){assert(D[t][j]%best==0);int a=D[t][j]/best;if(!a)continue;for(int i=t;i<q;i++)D[i][j]=(D[i][j]-a*D[i][t])&mask;for(int i=0;i<k;i++)inv[t][i]=(inv[t][i]+a*inv[j][i])&mask;}
 diag.push_back(best);
 }for(int i=t;i<q;i++)if(b[i])return {false};vector<int>sol(t);for(int i=0;i<t;i++)sol[i]=b[i]/diag[i];return {true,labels,diag,sol,inv};
}
