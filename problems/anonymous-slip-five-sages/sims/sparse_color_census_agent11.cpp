// Enumerate normalized total dominating sets of EXACT size k; filter histogram capacities.
#include <cstdint>
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <vector>
using namespace std;using U=__uint128_t;using V=array<int,3>;using P=array<int,5>;
const U all=(U(1)<<100)-1;U N[100];long long nodes=0,solutions=0,projected=0;vector<int> sol;vector<array<int,5>> seats;vector<V> vv;vector<vector<int>> inc(100);
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){assert(x);return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return U(1)<<i;}
void emit(){solutions++; U C=0;for(int i:sol)C|=bit(i);int h[120];for(int j=0;j<120;j++){h[j]=0;for(int x:seats[j])h[j]+=bool(C&bit(x));}bool ok=true;for(int v=0;v<100;v++){int count[5]={};for(int j:inc[v])count[h[j]-bool(C&bit(v))]++;for(int q=0;q<5;q++)if(count[q]>5-q)ok=false;}if(ok){projected++;for(int i:sol)cout<<i<<",";cout<<"\n";}}
void extend(U avail,int k){if(!k){emit();return;}for(U x=avail;x;x&=x-1){int i=first(x);avail&=~bit(i);if(pc(avail)<k-1)break;sol.push_back(i);extend(avail,k-1);sol.pop_back();}}
void dfs(U unc,U avail,int k){nodes++;if(!unc){extend(avail,k);return;}if(!k)return;int n=pc(unc),maxgain=0;vector<pair<int,int>> gains;for(U x=avail;x;x&=x-1){int i=first(x),g=pc(N[i]&unc);if(g){gains.push_back({g,i});maxgain=max(maxgain,g);}}
 if(maxgain*k<n)return;
 sort(gains.rbegin(),gains.rend());int sum=0;for(int j=0;j<k&&j<(int)gains.size();j++)sum+=gains[j].first;if(sum<n)return;
 int deg=101;U options=0;for(U x=unc;x;x&=x-1){int i=first(x);U o=N[i]&avail;int d=pc(o);if(!d)return;if(d<deg){deg=d;options=o;}}
 U demands=unc,used=0;int pack=0;while(demands){int bv=-1,bd=101;for(U x=demands;x;x&=x-1){int i=first(x);int d=pc(N[i]&avail);if(d<bd){bd=d;bv=i;}}U c=N[bv]&avail;pack++;if(pack>k)return;used|=c;for(U x=demands;x;x&=x-1){int i=first(x);if(N[i]&used)demands&=~bit(i);}}
 for(auto [gain,i]:gains)if(options&bit(i)){avail&=~bit(i);sol.push_back(i);dfs(unc&~N[i],avail,k-1);sol.pop_back();}
}
int main(int argc,char**argv){int k=argc>1?atoi(argv[1]):7;assert(k>=1&&k<=100);P p={0,1,2,3,4};vector<array<V,5>> raw;map<V,int> id;do{array<V,5>a;for(int j=0;j<5;j++){a[j]={j?p[j-1]:5,p[j],j<4?p[j+1]:5};id.emplace(a[j],0);}raw.push_back(a);}while(next_permutation(p.begin(),p.end()));int n=0;for(auto &[v,i]:id){i=n++;vv.push_back(v);}assert(n==100);for(auto a:raw){array<int,5> s;for(int j=0;j<5;j++){s[j]=id[a[j]];inc[s[j]].push_back(seats.size());}seats.push_back(s);for(auto x:a)for(auto y:a)if(x!=y)N[id[x]]|=bit(id[y]);}U ep=0;int e=id[{5,0,1}],t=id[{0,1,2}];for(int i=0;i<100;i++){bool end=vv[i][0]==5||vv[i][2]==5;if(end)ep|=bit(i);assert(pc(N[i])==(end?21:18)&&inc[i].size()==6);}
 for(int mode=0;mode<2;mode++){int s=mode?t:e;U avail=(mode?all&~ep:all)&~bit(s);sol={s};nodes=solutions=projected=0;dfs(all&~N[s],avail,k-1);cout<<"k "<<k<<" mode "<<mode<<" COMPLETE nodes "<<nodes<<" solutions "<<solutions<<" projected "<<projected<<"\n"<<flush;}
}
