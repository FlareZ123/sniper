#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint64_t;
int n;
int ij[10][10];
using Rows=vector<unsigned>;
Rows rows(Mask m){ Rows r(n); for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(m>>ij[i][j]&1){r[i]|=1u<<j;r[j]|=1u<<i;}return r; }
bool true_twins(const Rows&r){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if((r[i]^(r[j]))==((1u<<i)|(1u<<j))&&(r[i]>>j&1))return true;return false;}
bool tf(const Rows&r){if(true_twins(r))return true; bool seen[1024]={};for(auto x:r)seen[x]=true; vector<int> p(n);iota(p.begin(),p.end(),0);vector<int>d(n);for(int i=0;i<n;i++)d[i]=popcount(r[i]);while(next_permutation(p.begin(),p.end())){bool ok=true;for(int i=0;i<n;i++)if(d[i]!=d[p[i]]){ok=false;break;}if(!ok)continue;for(auto x:r){unsigned y=0;while(x){int i=countr_zero(x);x&=x-1;y|=1u<<p[i];}if(!seen[y]){ok=false;break;}}if(ok)return true;}return false;}
bool check(const vector<int>&reps,int rem,Mask m){if(!rem)return tf(rows(m));int i=countr_zero((unsigned)rem);rem^=1<<i;for(int j=i+1;j<(int)reps.size();j++)if(rem>>j&1){if(check(reps,rem^(1<<j),m^(Mask(1)<<ij[reps[i]][reps[j]])))return true;}return false;}
void edges(Mask m){for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(m>>ij[i][j]&1)cout<<i<<"-"<<j<<" ";}
int main(){for(n=2;n<=7;n++){int e=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)ij[i][j]=ij[j][i]=e++;uint64_t cases=0,success=0,fail=0;for(Mask m=0;m<(Mask(1)<<e);m++){auto r=rows(m);vector<int>reps;bool eligible=true;for(int i=0;i<n;i++){if(find(r.begin(),r.begin()+i,r[i])!=r.begin()+i)continue;int k=count(r.begin()+i,r.end(),r[i]);if(k>2){eligible=false;break;}if(k==2)reps.push_back(i);}if(!eligible||reps.empty()||reps.size()%2||true_twins(r))continue;cases++;if(check(reps,(1<<reps.size())-1,m)){success++;}else{if(fail==0){cout<<"first obstruction n="<<n<<" edges=";edges(m);cout<<" mask="<<m<<" F="<<reps.size()<<endl;}fail++;}}cout<<"n="<<n<<" ambiguous="<<cases<<" optimal TF="<<success<<" requires extra flip="<<fail<<endl;}}
