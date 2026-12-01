#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
long long comb(int n,int k){if(k<0||k>n)return 0;long long a=1;for(int i=1;i<=k;i++)a=a*(n+1-i)/i;return a;}
int kk(int m,int j){int ans=0;for(int k=j;k>0&&m;k--){int a=k;while(comb(a+1,k)<=m)a++;m-=comb(a,k);ans+=comb(a,k+1);}return ans;}
vector<int> triples,quads,edges;array<int,1024> idx;array<array<int,4>,210> nei;array<int,120> mat,seen;int tick=0;
bool augment(int q){for(int t:nei[q]){if(seen[t]==tick)continue;seen[t]=tick;if(mat[t]<0||augment(mat[t])){mat[t]=q;return true;}}return false;}
long long cases=0,quadmatches=0;void check(const vector<int>&e){mat.fill(-1);for(int q=0;q<210;q++){bool hit=false;for(int b:e)if((quads[q]&b)==b){hit=true;break;}if(!hit)continue;++tick;assert(augment(q));quadmatches++;}cases++;}
void rec(vector<int>&e,int start){check(e);if(e.size()==4)return;for(int i=start;i<(int)edges.size();i++){e.push_back(edges[i]);rec(e,i+1);e.pop_back();}}
int main(){for(int m=0;m<1024;m++){int k=popcount(unsigned(m));if(k==3){idx[m]=triples.size();triples.push_back(m);}if(k==4)quads.push_back(m);if(k==2&&m<256)edges.push_back(m);}assert(triples.size()==120&&quads.size()==210&&edges.size()==28);for(int q=0;q<210;q++){int j=0;for(int b=quads[q];b;b&=b-1)nei[q][j++]=idx[quads[q]^(b&-b)];}for(int m=49;m<=54;m++){vector<int>a;for(int k=0;k<=min(m,45);k++)if(min(kk(k,2),m-k)+kk(m-k,3)>m)a.push_back(k);cout<<"m="<<m<<" allowed=";for(int k:a){cout<<k<<",";assert(k<=4||11*k>3*m);}cout<<"\n";}vector<int> e;rec(e,0);cout<<"link graphs="<<cases<<" matched quadruples="<<quadmatches<<" PASS\n";assert(cases==1+28+comb(28,2)+comb(28,3)+comb(28,4));}
