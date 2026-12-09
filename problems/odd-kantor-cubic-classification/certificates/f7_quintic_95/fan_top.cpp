#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using T = array<int,12>;
int mod(int x){ x%=7;return x<0?x+7:x; }
int invs[7]={0,1,4,5,2,3,6};
// degree in transverse parameter s for f_0,...,f_5,g_0,...,g_5
int degrees[12]={0,1,2,3,4,5,1,2,3,4,5,6};
// interpolation: at target x, value at degree k, using nodes 0,...,k.
int weights[8][7][7];
int req[8][12];
int reqsz[8];
int keypos[8][12];
vector<T> tuples;
vector<map<long long,vector<int>>> indices(8);
int chosen[8];
long long counts[9]={};
ofstream out;
long long makekey(int d,const T &t){long long k=0;for(int j=0;j<reqsz[d];j++)k=k*7+t[keypos[d][j]];return k;}
void visit(int d){
 counts[d]++;
 if(d==8){for(int j=0;j<8;j++)out<<chosen[j]<<(j==7?'\n':' ');return;}
 T values={};
 for(int j=0;j<reqsz[d];j++){
  int c=keypos[d][j],k=degrees[c],v=0;for(int z=0;z<=k;z++)v+=weights[d][k][z]*tuples[chosen[z]][c];values[c]=mod(v);
 }
 auto it=indices[d].find(makekey(d,values));if(it==indices[d].end())return;
 for(int i:it->second){chosen[d]=i;visit(d+1);}
}
int main(int argc,char**argv){ifstream in(argv[1]);T t;while(in>>t[0]){for(int j=1;j<12;j++)in>>t[j];tuples.push_back(t);}assert(tuples.size()==145);
 for(int d=0;d<8;d++)for(int k=0;k<7;k++)for(int z=0;z<=k;z++){int a=1;for(int j=0;j<=k;j++)if(j!=z){a=mod(a*invs[mod(z-j)]);if(d!=7)a=mod(a*(d-j));}weights[d][k][z]=a;}
 for(int d=0;d<8;d++){for(int c=0;c<12;c++)if(degrees[c]<d)keypos[d][reqsz[d]++]=c;for(int i=0;i<(int)tuples.size();i++)indices[d][makekey(d,tuples[i])].push_back(i);}
 out.open(argv[2]);visit(0);assert(counts[8]==1153);for(int d=0;d<=8;d++)cerr<<d<<": "<<counts[d]<<"\n";
}
