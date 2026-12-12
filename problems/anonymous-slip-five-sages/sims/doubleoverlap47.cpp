// Disjoint new double-overlap exclusions from the prior no-high-anchor file.
// Usage: doubleoverlap47 rest47.txt next47.txt
#define main pack30_main
#include "pack30.cpp"
#undef main
using A=array<int,3>;using ull=unsigned long long;
struct Q{int id,k,z,d,c,idx;A m;array<int,11>S,N;};vector<A>T;
bool readq(istream&f,Q&q){if(!(f>>q.id>>q.k>>q.z>>q.d>>q.c>>q.idx))return false;for(int&i:q.m)f>>i;for(int&i:q.S)f>>i;for(int&i:q.N)f>>i;assert(f);return true;}
int main(int argc,char**argv){assert(argc==3);setup();for(int p=0;p<120;p++){int n=0;for(int q=0;q<120;q++)if(q!=p){int j=pc(view[p]&view[q]);assert(j<=2);n+=j==2;}assert(n==4);for(int i=0;i<4;i++){auto a=P[p];if(i==0)swap(a[3],a[4]);if(i==1)rotate(a.begin(),a.end()-1,a.end());if(i==2)rotate(a.begin(),a.begin()+1,a.end());if(i==3)swap(a[0],a[1]);int q=lower_bound(P.begin(),P.end(),a)-P.begin();assert(pc(view[p]&view[q])==2);}}
for(int a=0;a<6;a++)for(int b=0;b<6-a;b++)T.push_back({a,b,5-a-b});set<int>closed;ifstream s(argv[2]);assert(s);Q q;while(readq(s,q))if((q.k==12&&q.z==1)||(q.k==13&&q.z==2)||(q.k==11&&q.z==1))closed.insert(q.id);assert(s.eof());ifstream f(argv[1]);assert(f);ull tested=0,excluded=0;while(readq(f,q)){if(closed.count(q.id))continue;tested++;bool fail=false;for(int c=0;c<3&&!fail;c++)for(int i=0;i<11&&!fail;i++){int a=T[q.S[i]][c],n=q.N[i],d=max(0,2*a-6)*n,cap=0;for(int j=0;j<11;j++)if(j!=i)cap+=min((a/2)*n,(T[q.S[j]][c]/2)*q.N[j]);if(d>cap){printf("id=%d color=%d type=%d demand=%d cap=%d\n",q.id,c,q.S[i],d,cap);fail=true;}}excluded+=fail;}assert(f.eof());printf("tested=%llu excluded=%llu\n",tested,excluded);}
