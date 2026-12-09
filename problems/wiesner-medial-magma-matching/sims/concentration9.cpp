#include <bits/stdc++.h>
using namespace std;using H=array<int,6>;using G=array<H,6>;
const int a=10,m=6,n=16,R=7,z=1;
int C2(int x){return x*(x-1)/2;}
int ov(const H&x,const H&y){int s=0;for(int c=0;c<m;c++)s+=min(x[c],y[c]);return s;}
int cost(const H&x){int s=0;for(int c:x)s+=C2(c);return s;}
struct Case{H d,exception;bool operator<(const Case&c)const{return tie(d,exception)<tie(c.d,c.exception);}};
struct Row{H orig,red;int M,Mo;};
vector<Row> opt[m];Case cs;H vh;int q,p,cap;G O,Gred;long long nodes[7],leaves,canon,afterrank;vector<array<int,6>> perms,allperms;
vector<Case> cases(int k){set<Case> all;for(int q=0;q<=min(k,6);q++){
 // choose q B exceptions, assign their output colors !=z, and the remaining k-q exception colors in A (with repetition).
 H d{};d.fill(z);H e{};
 function<void(int,int)> ac=[&](int i,int rem){if(i==m){if(rem)return;Case c{d,e};for(auto pp:allperms){Case cc;for(int b=0;b<m;b++){cc.d[pp[b]]=pp[d[b]];cc.exception[pp[b]]=e[b];}if(cc<c)return;}all.insert(c);return;}if(i==z){ac(i+1,rem);return;}for(e[i]=0;e[i]<=rem;e[i]++)ac(i+1,rem-e[i]);};
 function<void(int,int)> bc=[&](int b,int rem){if(b==m){if(!rem)ac(0,k-q);return;}d[b]=z;bc(b+1,rem);if(rem)for(int w=0;w<m;w++)if(w!=z){d[b]=w;bc(b+1,rem-1);}d[b]=z;};bc(0,q);
 }return {all.begin(),all.end()};}
void init(Case c,int k){cs=c;q=0;vh=c.exception;for(int b=0;b<m;b++)if(c.d[b]!=z){q++;vh[c.d[b]]++;}p=k-q;vh[z]=17-k;cap=164+p*(19-p)/2;
 perms.clear();for(auto pp:allperms){Case cc;for(int b=0;b<m;b++){cc.d[pp[b]]=pp[c.d[b]];cc.exception[pp[b]]=c.exception[b];}if(!(cc<c)&&!(c<cc))perms.push_back(pp);}
 for(int b=0;b<m;b++){opt[b].clear();for(int k=0;k<243;k++){int t=k,s=0;H g{};for(int c=0;c<m;c++)if(c!=b){g[c]=t%3;t/=3;s+=g[c];}g[b]=11-s;if(g[b]<3)continue;int d=cs.d[b];if(g[d]==0)continue;H full=g;full[0]+=6;if(ov(full,vh)>8)continue;H r=g;--r[d];opt[b].push_back({g,r,cost(r),cost(g)});}sort(opt[b].begin(),opt[b].end(),[](Row const&u,Row const&v){return u.M<v.M;});}}
int penalty(int color){int L=0;for(int r=0;r<a;r++){vector<int>w={2*(r-1)};for(int b=0;b<m;b++)if(Gred[b][color])w.push_back(2*(r-Gred[b][color]));for(int s=0;s<a;s++)if(s!=r)w.push_back(r+s-5);sort(w.begin(),w.end());int pen=0;for(int x:w)pen-=min(x,0);int best=10000,top=color==0?5:color==z?(r<p?8:7):16;for(int h=0;h<=min(top,(int)w.size());h++){if(h||r>=Gred[color][color])best=min(best,pen);if(h<(int)w.size())pen+=w[h];}L+=best;}return L;}
map<int,long long> dist,dist2;void handle(int M){leaves++;for(auto pp:perms){G h;for(int b=0;b<m;b++)for(int c=0;c<m;c++)h[b][c]=O[pp[b]][pp[c]];if(h<O)return;}canon++;dist[M]++;if(penalty(0)+penalty(z)>2*(cap-M))return;afterrank++;dist2[M]++;
 if(getenv("PRINT")){cout<<q<<" "<<p;for(int b=0;b<m;b++)cout<<" "<<cs.d[b];for(int c=0;c<m;c++)cout<<" "<<cs.exception[c];for(int b=0;b<m;b++)for(int c=0;c<m;c++)cout<<" "<<Gred[b][c];cout<<"\n";}}
int ord[m],mins[7],minsO[7];
void rec(int dep,int M,int Mo){nodes[dep]++;if(dep==m){handle(M);return;}int b=ord[dep];for(auto const&r:opt[b]){if(M+r.M+mins[dep+1]>cap)break;if(Mo+r.Mo+minsO[dep+1]>237)continue;bool ok=true;for(int j=0;j<dep;j++){int c=ord[j];if(ov(r.orig,O[c])>2||ov(r.red,Gred[c])>(cs.d[b]==z&&cs.d[c]==z?1:2)){ok=false;break;}}if(!ok)continue;O[b]=r.orig;Gred[b]=r.red;rec(dep+1,M+r.M,Mo+r.Mo);}}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):2;array<int,6> pp{};iota(pp.begin(),pp.end(),0);do{if(pp[0]==0&&pp[1]==1)allperms.push_back(pp);}while(next_permutation(pp.begin(),pp.end()));auto cc=cases(k);cerr<<"k="<<k<<" cases="<<cc.size()<<"\n";long long totals[7]={},surv[7]={};int j=0;for(auto c:cc){int idx=j++;init(c,k);if(argc>2&&q!=atoi(argv[2]))continue;if(argc>3&&idx!=atoi(argv[3]))continue;bool empty=false;for(int b=0;b<m;b++)if(opt[b].empty())empty=true;if(empty)continue;iota(ord,ord+6,0);sort(ord,ord+6,[](int b,int c){return opt[b].size()<opt[c].size();});mins[6]=minsO[6]=0;for(int j=5;j>=0;j--){int b=ord[j];mins[j]=mins[j+1]+opt[b][0].M;int d=999;for(auto&r:opt[b])d=min(d,r.Mo);minsO[j]=minsO[j+1]+d;}fill(nodes,nodes+7,0);leaves=canon=afterrank=0;dist.clear();dist2.clear();rec(0,0,0);totals[q]+=canon;surv[q]+=afterrank;cerr<<"idx "<<idx<<" q="<<q<<" p="<<p<<" d";for(int x:cs.d)cerr<<" "<<x;cerr<<" Aexception";for(int x:cs.exception)cerr<<" "<<x;cerr<<" leaves="<<leaves<<" canonical="<<canon<<" afterrank="<<afterrank<<" M";for(auto [x,c]:dist)cerr<<" "<<x<<":"<<c;cerr<<"\n";}cerr<<"totals";for(int j=0;j<=k;j++)cerr<<" "<<j<<":"<<totals[j]<<"/"<<surv[j];cerr<<"\n";}
