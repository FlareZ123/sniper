// Exact finite reduction for eight-vertex deletion-acyclic outer obstruction.
// g++ -std=c++17 -O3 eight_vertex_nonpure90.cpp && ./a.out
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
int main(){
 int n=7; vector<array<int,2>> pairs; int pe[7][7]; vector<array<int,3>> triples; vector<int> triMask; int te[1<<7];
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){pe[i][j]=pe[j][i]=pairs.size();pairs.push_back({i,j});}
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++){te[(1<<i)|(1<<j)|(1<<k)]=triples.size();triples.push_back({i,j,k});triMask.push_back((1<<pe[i][j])|(1<<pe[i][k])|(1<<pe[j][k]));}
 vector<U> four; vector<U> byv(n); for(int m=0;m<1<<n;m++){if(__builtin_popcount(m)==4){U f=0;for(int v=0;v<n;v++)if(m>>v&1)f|=1ULL<<te[m^(1<<v)];four.push_back(f);} if(__builtin_popcount(m)==3)for(int v=0;v<n;v++)if(m>>v&1)byv[v]|=1ULL<<te[m];}
 vector<array<int,7>> perms; array<int,7> p={0,1,2,3,4,5,6}; do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 vector<array<int,21>> emaps;for(auto p:perms){array<int,21> a;for(int i=0;i<21;i++)a[i]=pe[p[pairs[i][0]]][p[pairs[i][1]]];emaps.push_back(a);}
 vector<char> seen(1<<21); long graphs=0, options=0, valid=0, full2=0, fullQ=0; vector<long> hist(8); vector<pair<int,U>> passing, rational;
 for(int G=0;G<1<<21;G++){
 int d=__builtin_popcount((unsigned)G);if(d>7||d==0||seen[G])continue; graphs++;hist[d]++;
 vector<int> edges;for(int j=0;j<21;j++)if(G>>j&1)edges.push_back(j);for(auto a:emaps){int H=0;for(int e:edges)H|=1<<a[e];seen[H]=1;}
 U force=0,optional=0; for(int j=0;j<35;j++){int t=__builtin_popcount((unsigned)(G&triMask[j]));if(t==1)force|=1ULL<<j;if(t>=2)optional|=1ULL<<j;}
 int need=20-d-__builtin_popcountll(force); if(need<0||need>__builtin_popcountll(optional))continue;
 int gd[7]={};for(int e:edges){gd[pairs[e][0]]++;gd[pairs[e][1]]++;}
 for(U O=optional;;O=(O-1)&optional){if(__builtin_popcountll(O)==need){options++;U E=force|O;bool ok=true; for(int v=0;v<n;v++)if(gd[v]+__builtin_popcountll(E&byv[v])<d){ok=false;break;} if(ok)for(U f:four)if(__builtin_popcountll(E&f)==1){ok=false;break;}
 if(ok){valid++;int piv[21]={},rk=0; for(int j=0;j<35;j++)if(!(E>>j&1)){int v=G&triMask[j];while(v){int k=31-__builtin_clz((unsigned)v);if(piv[k])v^=piv[k];else{piv[k]=v;rk++;break;}}}if(rk==d){full2++;passing.push_back({G,E});}
 // Signed rank mod 1009. Hadamard bound makes this exact over Q.
 const int P=1009; int mat[21][21]={},r=0;
 for(int j=0;j<35;j++)if(!(E>>j&1)){auto [a,b,c]=triples[j];int v[21]={};if(G>>pe[a][b]&1)v[pe[a][b]]=1;if(G>>pe[a][c]&1)v[pe[a][c]]=P-1;if(G>>pe[b][c]&1)v[pe[b][c]]=1;
 for(int k:edges)if(v[k]){if(mat[k][k]){int x=v[k], y=mat[k][k];for(int l:edges)v[l]=(v[l]*y-x*mat[k][l]+P*P)%P;}else{copy(v,v+21,mat[k]);r++;break;}}
 }
 if(r==d){rational.push_back({G,E});fullQ++;if(fullQ<=10)cerr<<"rank1009 "<<G<<" "<<E<<" F2="<<rk<<"/"<<d<<"\n";}
 }
 }if(O==0)break;}
 }
 cerr<<"graphs="<<graphs<<" options="<<options<<" valid="<<valid<<" full2="<<full2<<" full1009="<<fullQ<<"\n";for(int d=1;d<=7;d++)cerr<<d<<":"<<hist[d]<<" ";cerr<<"\n";
 assert(graphs==145 && options==7059 && valid==41);
 assert(passing.empty() && rational.size()==1);
 assert(rational[0].first==2380 && rational[0].second==248396867ULL);
 cout<<"PASS: unique integer-rank candidate and no full mod-2 rank\n";
}
