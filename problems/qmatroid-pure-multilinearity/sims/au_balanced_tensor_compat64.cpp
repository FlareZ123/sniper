#define main top64_main
#include "au_balanced_tensor_top64.cpp"
#undef main
#include <map>
Mat unpack64(Bits v){Mat r;for(int i=0;i<6;i++)r[i]=(v>>(6*i))&63;return r;}
struct Compat {
 Mat a,b; array<Bits,64> po{};array<array<Bits,64>,64> qo{};map<Bits,int> target,used;array<int,64> p{},q{};vector<int> basis{1,2,4,8,16,32};int pa,qa;long long pnodes=0,qnodes=0,pleaves=0,pairs=0;ostream& out;
 Compat(Mat A,Mat B,ostream& os):a(A),b(B),out(os){
  for(int z=1;z<64;z++){int az=action(a,z),bz=action(b,z);assert(planes[z][az][bz]);Bits m=1;for(int w=1;w<64;w++)if(!__builtin_parity(w&z)&&!__builtin_parity(w&az)&&!__builtin_parity(w&bz))m|=Bits(1)<<w;assert(__builtin_popcountll(m)==8);target[m]++;}
  // Independent direct all-point incidence check, including multiplicities.
  for(int x=1;x<64;x++){int nx=0;for(auto [m,c]:target)if(m>>x&1)nx+=c;assert(nx==7);for(int y=1;y<64;y++){int n=0;for(int z=1;z<64;z++){Bits m=planes[z][action(a,z)][action(b,z)];if((m>>x&1)&&(m>>y&1))n++;}assert(n==0||n==1||n==3||n==7);}}
  for(auto [m,c]:target)for(int w=1;w<64;w++)if(m>>w&1){for(int v=1;v<64;v++)if(v!=w&&(m>>v&1)){po[w]|=Bits(1)<<v;qo[w][v]|=m&~(Bits(1)|(Bits(1)<<w)|(Bits(1)<<v)|(Bits(1)<<(w^v)));}}
  // Canonical anchor chosen from the least mask, then least two basis vectors.
  for(auto [m,c]:target)if(m>>1&1){pa=__builtin_ctzll(m&~Bits(3));qa=__builtin_ctzll(m&~(Bits(3)|(Bits(1)<<pa)|(Bits(1)<<(pa^1))));break;}
  assert((qo[1][pa]>>qa)&1);p[1]=pa;q[1]=qa;
 }
 void qdfs(int d){qnodes++;if(d==6){pairs++;Mat P,Q;for(int i=0;i<6;i++){P[i]=p[1<<i];Q[i]=q[1<<i];}map<Bits,int> direct;for(int z=1;z<64;z++){Bits m=planes[z][p[z]][q[z]]|1;direct[m]++;}assert(direct==target);out<<packed(a)<<' '<<packed(b)<<' '<<packed(P)<<' '<<packed(Q)<<'\n';return;}
  int n=1<<d;Bits cand=qo[n][p[n]];while(cand){int v=__builtin_ctzll(cand);cand&=cand-1;int k=0;array<Bits,32> masks{};for(;k<n;k++){int w=n+k;int s=v^q[k];if(!(qo[w][p[w]]>>s&1))break;Bits m=planes[w][p[w]][s]|1;auto it=target.find(m);assert(it!=target.end());if(used[m]>=it->second)break;used[m]++;masks[k]=m;q[w]=s;}if(k==n)qdfs(d+1);for(int j=0;j<k;j++)used[masks[j]]--;}
 }
 void pdfs(int d){pnodes++;if(d==6){pleaves++;qdfs(1);return;}int n=1<<d;Bits cand=po[n];while(cand){int v=__builtin_ctzll(cand);cand&=cand-1;bool ok=true;for(int z=0;z<n;z++){int w=z+n,s=v^p[z];if(!(po[w]>>s&1)){ok=false;break;}p[w]=s;}if(ok)pdfs(d+1);}}
 void run(){used[planes[1][pa][qa]|1]=1;pdfs(1);}
};
int main(int argc,char**argv){assert(argc==3);init_planes();ifstream in(argv[1]);ofstream os(argv[2]);Bits a,b;long long tops=0,ctops=0,pnodes=0,qnodes=0,pleaves=0,pairs=0;while(in>>a>>b){Compat c(unpack64(a),unpack64(b),os);c.run();tops++;ctops+=c.pairs>0;pnodes+=c.pnodes;qnodes+=c.qnodes;pleaves+=c.pleaves;pairs+=c.pairs;cout<<"TOP "<<a<<' '<<b<<" Pnodes="<<c.pnodes<<" Pleaves="<<c.pleaves<<" Qnodes="<<c.qnodes<<" pairs="<<c.pairs<<endl;}cout<<"TOTAL tops="<<tops<<" compatible="<<ctops<<" Pnodes="<<pnodes<<" Pleaves="<<pleaves<<" Qnodes="<<qnodes<<" pairs="<<pairs<<endl;}
