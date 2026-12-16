#define main quadratic_main
#include "affine-mixed-quadratic-agent65.cpp"
#undef main
#include <sstream>
#include <fstream>
using Row=array<uint64_t,12>;
struct Lin{array<Row,692> piv{};bool used[692]={};int rank=0;
 bool add(Row r){for(int k=0;k<11;k++)while(r[k]){int i=64*k+__builtin_ctzll(r[k]);if(i>=691)return false;if(!used[i]){piv[i]=r;used[i]=1;rank++;return true;}for(int l=k;l<12;l++)r[l]^=piv[i][l];}return !(r[11]&1);}
};
// 508 projected coordinates, 127 independent z_i bits, 56 arbitrary right offsets.
// RHS at index 691, stored in the same word (index 10), not at index 704.
void flip(Row& r,int k){r[k/64]^=uint64_t(1)<<(k%64);}
vector<W> allflats(W C){set<W> out;for(W a=C;a;){int x=first(a);a^=bit(x);W D=0;for(W b=a;b;){int y=first(b);b^=bit(y);D|=bit(y^x);}for(W b=D;b;){int y=first(b);b^=bit(y);for(W c=b;c;){int z=first(c);c^=bit(z);int yz=y^z;if(!(D&bit(yz)))continue;for(W d=c;d;){int u=first(d);d^=bit(u);if(u==yz)continue;W P=bit(u^y)|bit(u^z)|bit(u^yz);if((D&P)==P)out.insert(bit(x)|bit(x^y)|bit(x^z)|bit(x^yz)|bit(x^u)|bit(x^u^y)|bit(x^u^z)|bit(x^u^yz));}}}}return {out.begin(),out.end()};}
W image(const Fn& f,const array<int,3>&d,int w){W S=0;int J[8];for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];J[e]=s%Q;}for(int x=1;x<128;x++){int v=f[x]&127;if((f[x]>>7)^w){for(int j:J)S|=bit(v^M[x][pw[j]]);}else S|=bit(v);}return S;}
int checkparity(const Fn& f,const array<int,3>&d,int w,W flat){int c=first(flat);vector<int> U;for(W z=flat;z;){int u=first(z);z^=bit(u);U.push_back(u^c);}int dual[16]={};int k=1;for(int j=1;j<128;j++){bool good=true;for(int u:U)if(T[M[j][u]]){good=false;break;}if(!good)continue;bool seen=false;for(int i=0;i<k;i++)if(dual[i]==j)seen=true;if(!seen){for(int i=0;i<k;i++)dual[i+k]=dual[i]^j;k*=2;}}if(k!=16)abort();
 int J[8];for(int e=0;e<8;e++){int s=0;for(int k=0;k<3;k++)if(e>>k&1)s+=d[k];J[e]=s%Q;}Lin L;for(int h=0;h<Q;h++){int t=pw[h];int D[8],I[8];for(int j=0;j<8;j++){int i=(h+Q-J[j])%Q;I[j]=i;int v=f[pw[i]];D[j]=(v&127)^c^((((v>>7)^w))?t:0);}for(int a=1;a<16;a++){int ch=dual[a],tf=M[ch][t];Row r{};int m=0;for(int j=0;j<8;j++)if(!T[M[ch][D[j]]]){m++;for(int q=0;q<4;q++)if(a>>q&1)flip(r,4*I[j]+q);if(T[tf])flip(r,508+I[j]);for(int q=0;q<7;q++)if(T[M[tf][1<<q]])flip(r,635+7*j+q);}if(m%2)return -2;if(m/2%2)flip(r,691);if(!L.add(r))return -1;}}
 return L.rank;
}
int main(int argc,char**argv){prep();auto ds=cubes();if(ds.size()!=5490)abort();long long inputs=0,flats=0,ok=0;for(int z=1;z<argc;z++){ifstream file(argv[z]);string line;while(getline(file,line))if(line.rfind("SURVIVE ",0)==0){istringstream s(line);string tmp;int id;unsigned params;int w; s>>tmp>>id>>tmp;params=stoul(tmp.substr(7));s>>tmp;w=stoi(tmp.substr(2));auto F=basis(ds[id]);Fn f{};for(int i=0;i<28;i++)if(params>>i&1)xorf(f,F[i]);auto fs=allflats(~image(f,ds[id],w));if(fs.empty())abort();inputs++;for(W flat:fs){flats++;int r=checkparity(f,ds[id],w,flat);if(r>=0){ok++;cout<<"PARITY "<<id<<" params="<<params<<" w="<<w<<" rank="<<r<<" flat=";for(W z=flat;z;){int q=first(z);z^=bit(q);cout<<q<<",";}cout<<"\n";}else cout<<"REJECT "<<id<<" params="<<params<<" w="<<w<<" code="<<r<<"\n";}cout.flush();}}cerr<<"DONE inputs="<<inputs<<" flats="<<flats<<" consistent="<<ok<<"\n";}
