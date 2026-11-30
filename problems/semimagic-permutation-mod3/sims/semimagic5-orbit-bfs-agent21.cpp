#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <queue>
#include <cassert>
using namespace std;
constexpr int N=5, B=243;
using R=array<int,N>;
using U=uint64_t;
int pw[N]={1,3,9,27,81};
int digs[B][N], addcell[B][N][2], permrow[120][B];
vector<R> perms,rep;
vector<int> rs[3],res;
vector<U> mult;
unordered_map<U,int> id;
U key(R a){sort(a.begin(),a.end()); U x=0; for(int z:a)x=x*B+z;return x;}
int rowres(int x){int s=0;for(int z:digs[x])s+=z;return s%3;}
int weight(R a){int r=120,k=1;for(int i=1;i<N;i++){if(a[i]==a[i-1]){k++;r/=k;}else k=1;}return r;}
void add(R a,int s){
 U x=key(a);if(id.count(x))return;
 int i=rep.size();rep.push_back(a);res.push_back(s);mult.push_back(0);
 for(int p=0;p<120;p++){R b;for(int j=0;j<N;j++)b[j]=permrow[p][a[j]];sort(b.begin(),b.end());U y=key(b);if(id.emplace(y,i).second)mult[i]+=weight(b);else assert(id.at(y)==i);}
}
void enumerate(int s){
 const auto& rows=rs[s];
 for(int i=0;i<81;i++)for(int j=i;j<81;j++)for(int k=j;k<81;k++)for(int l=k;l<81;l++){
  R a={rows[i],rows[j],rows[k],rows[l],0};int x=0;for(int c=0;c<N;c++){int v=(s-digs[a[0]][c]-digs[a[1]][c]-digs[a[2]][c]-digs[a[3]][c])%3;if(v<0)v+=3;x+=v*pw[c];}if(x<a[3])continue; a[4]=x;assert(rowres(x)==s);add(a,s);
 }
}
int main(){
 R p={0,1,2,3,4};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 for(int r=0;r<B;r++){int x=r;for(int c=0;c<N;c++){digs[r][c]=x%3;x/=3;}rs[rowres(r)].push_back(r);for(int c=0;c<N;c++)for(int t=0;t<2;t++)addcell[r][c][t]=r+(((digs[r][c]+t+1)%3)-digs[r][c])*pw[c];for(int i=0;i<120;i++){int v=0;for(int c=0;c<N;c++)v+=digs[r][perms[i][c]]*pw[c];permrow[i][r]=v;}}
 id.reserve(1300000);
 for(int s=0;s<3;s++){enumerate(s);cerr<<"enumerated s="<<s<<" orbits="<<rep.size()<<" row multisets="<<id.size()<<"\n";}
 U counts[3]={};for(size_t i=0;i<rep.size();i++)counts[res[i]]+=mult[i];for(int s=0;s<3;s++){cerr<<"s="<<s<<" states="<<counts[s]<<"\n";assert(counts[s]==43046721ULL);}
 vector<int> d(rep.size(),-1);queue<int> q;R zero{};int z=id.at(key(zero));q.push(z);d[z]=0;
 while(!q.empty()){int i=q.front();q.pop();const R a=rep[i];for(const R& p:perms)for(int t=0;t<2;t++){R b;for(int j=0;j<N;j++)b[j]=addcell[a[j]][p[j]][t];int k=id.at(key(b));if(d[k]<0){d[k]=d[i]+1;q.push(k);}}}
 U layer[20][3]={};int orbits[20][3]={},md[3]={};for(size_t i=0;i<rep.size();i++){assert(d[i]>=0&&d[i]<20);layer[d[i]][res[i]]+=mult[i];orbits[d[i]][res[i]]++;md[res[i]]=max(md[res[i]],d[i]);}
 for(int j=0;j<=*max_element(md,md+3);j++){cout<<j;for(int s=0;s<3;s++)cout<<" "<<layer[j][s]<<" ("<<orbits[j][s]<<")";cout<<"\n";}
 for(int s=0;s<3;s++){cout<<"max residue "<<s<<" = "<<md[s]<<"\n";int ct=0;for(size_t i=0;i<rep.size();i++)if(res[i]==s&&d[i]==md[s]){if(ct++>=10)continue;cout<<"witness orbit size="<<mult[i]<<"\n";for(int r:rep[i]){for(int c=0;c<N;c++)cout<<digs[r][c]<<" ";cout<<"\n";}}cout<<"extreme orbits="<<ct<<"\n";}
}
