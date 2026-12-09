// Stage 2: enumerate normalized noncollinear 11-subsets of F11^2 with zero moments
// through degree two, by a complete 4+4 meet-in-middle.
#include <bits/stdc++.h>
using namespace std;constexpr int P=11, K=161051,C=31;
using Sig=array<uint8_t,12>;using Hist=array<uint8_t,C>;
int mod(int x){return (x%P+P)%P;}
int encode(array<int,5> a){int r=0;for(int j=4;j>=0;j--)r=P*r+mod(a[j]);return r;}
array<int,5> decode(int a){array<int,5>b;for(int j=0;j<5;j++){b[j]=a%P;a/=P;}return b;}
array<int,5> add(array<int,5>a,array<int,5>b){for(int j=0;j<5;j++)a[j]+=b[j];return a;}
array<int,5> moment(int x,int y){return {x,y,x*x%P,x*y%P,y*y%P};}
struct Pt{int x,y;array<int,5> m;array<uint64_t,12>proj;};
vector<Pt> pts;vector<vector<uint32_t>> buckets(K);
unordered_map<uint64_t,int> cls;array<uint64_t,11>Z;array<uint64_t,12> tri{};
vector<set<Hist>> hist(2);vector<array<int,31>> allow(2); // two slice types
set<Hist> allhist;
int main(){ifstream in("class_profiles.tsv");uint64_t code;int c,d,v;while(in>>code>>c>>d>>v)cls[code]=c;assert(cls.size()==2905);
 ifstream cf("classes88.log");string line;vector<vector<int>>fam;while(getline(cf,line)){if(line.find("CLASSES ")==0){int n=stoi(line.substr(8));for(int i=0;i<n;i++){getline(cf,line);istringstream ss(line);vector<int>a;while(ss>>c)a.push_back(c);assert(a.size()==8);fam.push_back(a);}}}
 assert(fam.size()==86);set<int>A,B;for(int i=0;i<43;i++){A.insert(fam[i][0]);B.insert(fam[i][2]);}for(int r=0;r<2;r++)for(int i=0;i<8;i++){set<int> a;for(int j=0;j<43;j++)a.insert(fam[r*43+j][i]);assert(a==((i==2||i==5||(r==1&&i==3))?B:A));}for(int x:A)allow[0][x]=1;for(int x:B)allow[1][x]=1;cerr<<"allowed A:";for(int x:A)cerr<<" "<<x;cerr<<"\nallowed B:";for(int x:B)cerr<<" "<<x;cerr<<"\n";
 Z[0]=1;for(int i=1;i<P;i++)Z[i]=P*Z[i-1];array<int,5>target{};
 for(int x=0;x<P;x++)for(int y=0;y<P;y++){Pt p{};p.x=x;p.y=y;p.m=moment(x,y);for(int a=0;a<P;a++)p.proj[a]=Z[(x+a*y)%P];p.proj[11]=Z[y];if((x==0&&y==0)||(x==0&&y==1)||(x==1&&y==0)){for(int j=0;j<5;j++)target[j]-=p.m[j];for(int j=0;j<12;j++)tri[j]+=p.proj[j];}else pts.push_back(p);}
 assert(pts.size()==118);uint64_t n4=0;
 for(int i=0;i<118;i++)for(int j=i+1;j<118;j++){auto a=add(pts[i].m,pts[j].m);for(int k=j+1;k<118;k++){auto b=add(a,pts[k].m);for(int l=k+1;l<118;l++){int m=encode(add(b,pts[l].m));buckets[m].push_back((i<<24)|(j<<16)|(k<<8)|l);n4++;}}}
 cerr<<"foursets="<<n4<<"\n";assert(n4==7673835);
 uint64_t solutions=0,passed[2]{};
 for(int k=0;k<K;k++){auto a=decode(k);for(int j=0;j<5;j++)a[j]=target[j]-a[j];int z=encode(a);auto &B=buckets[z];for(uint32_t s:buckets[k]){uint32_t lb=((s&255)+1)<<24;auto it=lower_bound(B.begin(),B.end(),lb);for(;it!=B.end();++it){uint32_t t=*it;solutions++;array<uint8_t,8> idx{uint8_t(s>>24),uint8_t(s>>16),uint8_t(s>>8),uint8_t(s),uint8_t(t>>24),uint8_t(t>>16),uint8_t(t>>8),uint8_t(t)};Hist h{};bool ok[2]{true,true};for(int d=0;d<12;d++){uint64_t code=tri[d];for(int i:idx)code+=pts[i].proj[d];auto it2=cls.find(code);assert(it2!=cls.end());int cl=it2->second;h[cl]++;ok[0]&=allow[0][cl];ok[1]&=allow[1][cl];}allhist.insert(h);for(int b=0;b<2;b++)if(ok[b]){passed[b]++;hist[b].insert(h);}}}}
 cerr<<"normalized sets="<<solutions<<" all histograms="<<allhist.size()<<"\n";assert(solutions==4521165&&allhist.size()==4690&&passed[0]==3352647&&passed[1]==205620&&hist[0].size()==3444&&hist[1].size()==241);
 for(int b=0;b<2;b++){cerr<<"type="<<b<<" sets="<<passed[b]<<" histograms="<<hist[b].size()<<"\n";ofstream out(string("planar_type")+char('A'+b)+".tsv");for(auto h:hist[b]){for(int n:h)out<<n<<" ";out<<"\n";}}
}
