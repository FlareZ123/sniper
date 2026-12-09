#define main row_pair_main
#include "golden_core_pair_repair_agent14.cpp"
#undef main
#include <random>
#include <set>
#include <cmath>
struct Pal {
 int q,r;vector<uint32_t> ext;vector<int> masks,cl,sizes,k,counts;vector<vector<int>> inc;uint64_t leaves=0;R residue;bool found=false;double best=1e100;R bestR;vector<int> bestCounts;
 Pal(int Q,int R,vector<uint32_t>E,vector<int>P):q(Q),r(R),ext(E),masks(P){sort(masks.begin(),masks.end());masks.erase(unique(masks.begin(),masks.end()),masks.end());cl.push_back(0);for(int m=1;m<(1<<q);m++){int i=__builtin_ctz(m),u=m&(m-1);if((ext[i]&u)==(unsigned)u&&binary_search(cl.begin(),cl.end(),u))cl.push_back(m);}for(int c:cl)sizes.push_back(__builtin_popcount(c));k.assign(cl.size(),0);counts.assign(masks.size(),0);inc.resize(masks.size());residue=zero;for(int s:sizes)residue=residue+f[s][0];for(int i=0;i<(int)masks.size();i++)for(int j=0;j<(int)cl.size();j++)if((masks[i]&cl[j])==cl[j])inc[i].push_back(j);}
 void setn(int i,int n){int d=n-counts[i];if(d==0)return;for(int j:inc[i]){int s=sizes[j],a=k[j];k[j]+=d;residue=residue+f[s][a+d]-f[s][a];}counts[i]=n;}
 void dfs(int i,int rem){if(found)return;int n=masks.size();if(i==n-1){setn(i,rem);leaves++;if(residue==zero){found=true;return;}if((leaves&1023)==0){double phi=(1+sqrt(5.))/2,z=1/phi;double X=residue[0]-z*z*residue[2],Y=z*(residue[1]-z*z*residue[3]),U=residue[0]-phi*phi*residue[2],V=phi*(residue[1]-phi*phi*residue[3]);double en=X*X+Y*Y+.0001*(U*U+V*V);if(en<best){best=en;bestR=residue;bestCounts=counts;}}setn(i,0);return;}for(int c=0;c<=rem;c++){setn(i,c);dfs(i+1,rem-c);if(found)return;}setn(i,0);}
 void output()const{cout<<"q "<<q<<" r "<<r<<" palette ";for(int i:masks)cout<<i<<",";cout<<" counts ";for(int i:counts)cout<<i<<",";cout<<" ext ";for(int i:ext)cout<<i<<",";cout<<" residue ";for(int i:residue)cout<<i<<",";cout<<" leaves "<<leaves<<"\n";}
};
int main(int argc,char**argv){f[0][0]={1,0,0,0};for(int k=1;k<28;k++)f[0][k]=f[0][k-1]+mulx(f[0][k-1]);for(int s=1;s<28;s++)for(int k=0;k<28;k++)f[s][k]=mulx(f[s-1][k]);int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):14,mutate=argc>3?atoi(argv[3]):0;atomic<bool> found(false);uint64_t total=0;
#pragma omp parallel for schedule(dynamic,1) reduction(+:total)
for(int d=start;d<end;d++){int del=d%14-1;vector<int>E;for(int i=14;i<27;i++)if(i-14!=del)E.push_back(i);int q=E.size(),r=26-q;vector<uint32_t>e(q);vector<int>p(14);for(int i=0;i<q;i++){for(int j=0;j<q;j++)if(adj[E[i]]>>E[j]&1)e[i]|=1u<<j;for(int j=0;j<14;j++)if(adj[j]>>E[i]&1)p[j]|=1u<<i;}mt19937_64 rng(140000+d);if(mutate){for(int k=0;k<mutate;k++){int i=rng()%q,j=rng()%q;if(i==j)continue;e[i]^=1u<<j;e[j]^=1u<<i;}}Pal x(q,r,e,p);x.dfs(0,r);total+=x.leaves;
#pragma omp critical
{cout<<"case "<<d<<" result "<<x.found<<" leaves "<<x.leaves<<" distinct "<<x.masks.size()<<" sampled best "<<x.best<<"\n";if(x.found){found=true;x.output();}cout.flush();}}
cout<<"complete leaves "<<total<<" found "<<found<<"\n";}
