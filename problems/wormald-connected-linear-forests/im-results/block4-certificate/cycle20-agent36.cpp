#include <bits/stdc++.h>
using namespace std;
using U=uint64_t; constexpr int W=96;
struct B {
 array<U,W> x{};
 void set(int i){x[i/64]|=1ull<<(i%64);}
 bool subset(const B& z)const{for(int j=0;j<W;++j)if(x[j]&~z.x[j])return false;return true;}
 int count()const{int z=0;for(U a:x)z+=__builtin_popcountll(a);return z;}
 bool operator==(const B& b)const{return x==b.x;}
};
struct P{array<int,5> p;bool operator<(const P& a)const{return p<a.p;}};
struct Node{B b;int h,r,n,parent,letter;bool alive=true;};
vector<Node> nodes;vector<int> anti[3][4];vector<vector<B>> delta;
vector<int> rs,sz;vector<vector<int>> masks;vector<int> out;int N,m;
B step(const B& a,int i){
 B b;for(int j=0;j<W;++j){U x=a.x[j];while(x){
  int k=j*64+__builtin_ctzll(x);x&=x-1;const auto& d=delta[k][i];
  for(int l=0;l<W;++l)b.x[l]|=d.x[l];}}
 return b;
}
bool accept(const B& b,int r){
 bitset<128> found;
 for(int j=0;j<W;++j){U x=b.x[j];while(x){
  int k=j*64+__builtin_ctzll(x);x&=x-1;if(out[k]>=0)found.set(out[k]);}}
 for(int i=0;i<m;++i)if(rs[i]==r){
  bool ok=true;for(int k:masks[i])if(!found[k]){ok=false;break;}if(ok)return true;}
 return false;
}
void insert(B b,int h,int r,int parent,int i){
 int n=b.count();auto& A=anti[h][r];
 for(int k:A)if(nodes[k].n<=n&&nodes[k].b.subset(b))return;
 size_t t=0;for(int k:A){
  if(nodes[k].n>=n&&b.subset(nodes[k].b))nodes[k].alive=false;
  else A[t++]=k;}
 A.resize(t);A.push_back(nodes.size());nodes.push_back({b,h,r,n,parent,i,true});
}
int main(int argc,char**argv){
 cin>>N>>m;assert(N<=64*W&&m<=64);rs.resize(m);sz.resize(m);masks.resize(m);
 for(auto& r:rs)cin>>r;for(auto& c:sz)cin>>c;
 map<P,int> ids;
 for(int i=0;i<m;++i)for(int k=0;k<sz[i];++k){
  P p;for(auto&x:p.p)cin>>x;if(!ids.count(p)){int id=ids.size();ids[p]=id;}
  masks[i].push_back(ids[p]);}assert(ids.size()<=128);
 int k;cin>>k;B root;while(k--){int i;cin>>i;root.set(i);}
 delta.resize(N,vector<B>(m));out.resize(N,-1);
 for(int j=0;j<N;++j){
  P p;for(auto&x:p.p)cin>>x;auto it=ids.find(p);
  if(it!=ids.end())out[j]=it->second;
  for(int i=0;i<m;++i){cin>>k;while(k--){int z;cin>>z;delta[j][i].set(z);}}}
 string checkpoint=argc>1?argv[1]:"";long long limit=argc>2?stoll(argv[2]):LLONG_MAX;size_t start=0;long long done=0;
 if(!checkpoint.empty()&&ifstream(checkpoint,ios::binary).good()){
  ifstream f(checkpoint,ios::binary);size_t count;f.read((char*)&start,sizeof(start));f.read((char*)&done,sizeof(done));f.read((char*)&count,sizeof(count));nodes.resize(count);f.read((char*)nodes.data(),count*sizeof(Node));assert(f.good());for(int i=0;i<(int)nodes.size();i++)if(nodes[i].alive)anti[nodes[i].h][nodes[i].r].push_back(i);
 }else insert(root,0,1,-1,-1);
 long long initial=done;size_t j=start;
 for(;j<nodes.size();++j){
  if(!nodes[j].alive)continue;Node a=nodes[j];++done;
  if(done%250==0)cerr<<"done "<<done<<" nodes "<<nodes.size()
   <<" queue "<<nodes.size()-j<<" anti "<<anti[2][1].size()<<" "<<anti[2][3].size()<<"\n";
  for(int i=0;i<m;++i){
   B b=step(a.b,i);int h=min(2,a.h+1),r=(a.r+1+rs[i])%4;
   if(h==2&&!accept(b,r)){
    vector<int>w{i};int k=j;
    while(k>=0&&nodes[k].letter>=0){w.push_back(nodes[k].letter);k=nodes[k].parent;}
    reverse(w.begin(),w.end());cout<<"FAIL ";for(int c:w)cout<<c<<' ';cout<<endl;return 1;}
   insert(b,h,r,j,i);
  }
  if(!checkpoint.empty()&&done-initial>=limit&&j+1<nodes.size()){
   size_t next=j+1,count=nodes.size();ofstream f(checkpoint+".tmp",ios::binary);f.write((char*)&next,sizeof(next));f.write((char*)&done,sizeof(done));f.write((char*)&count,sizeof(count));f.write((char*)nodes.data(),count*sizeof(Node));f.close();assert(f.good());assert(rename((checkpoint+".tmp").c_str(),checkpoint.c_str())==0);cout<<"CHECKPOINT "<<done<<" nodes "<<count<<" next "<<next<<endl;return 0;
  }
 }
 cout<<"CLOSED "<<done<<" nodes "<<nodes.size()<<" anti "
  <<anti[2][1].size()<<" "<<anti[2][3].size()<<endl;
}
