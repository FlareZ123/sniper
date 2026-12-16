// General exact canonical-core specialization of selected relation-plane codes.
#define RANK3_HIGH_SYM_LIBRARY
#include "rank3_highsym20_threads.cpp"
#include <omp.h>
vector<FMat> bases_general(int code){using namespace rel;auto P=decode(code);vector<Trans> stab;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)if(mod(a*d-b*c)){int f=a?a:b?b:c?c:d;if(f!=1)continue;Trans t;assert(canonicalize(rel::comb(X,Y,a,b),rel::comb(X,Y,c,d),t)==4);stab.push_back(t);}assert(stab.size()==120);
 set<FMat> group;int count=0,pure=0;for(auto l:lines()){auto a=triple(X,Y,P,l.a),b=triple(X,Y,P,l.b),c=triple(X,Y,P,l.c);Trans t;if(canonicalize(a,b,t)!=4)continue;pure++;auto cp=transform_matrix(t,c);for(auto g:stab)if(encode(transform_matrix(g,cp))==code){count++;auto u=inverse3(fmul(g.u,t.u));for(int i=0;i<3;i++)for(int j=i+1;j<3;j++)swap(u[3*i+j],u[3*j+i]);group.insert(fnorm(u));}}
 assert(pure>=27&&count>0&&count%(int)group.size()==0);for(auto a:group)for(auto b:group)assert(group.count(fnorm(fmul(a,b))));vector<unsigned char> seen(K);vector<FMat> out;int cov=0;for(int z=1;z<K;z++){auto m=fdecode(z);if(fcode(fnorm(m))!=z||!det3(m))continue;if(seen[z])continue;out.push_back(m);for(auto g:group){int w=fcode(fnorm(fmul(g,m)));assert(!seen[w]);seen[w]=1;cov++;}}assert(cov==372000&&out.size()*group.size()==372000);cout<<"BASIS_ORBITS code="<<code<<" pure="<<pure<<" aut="<<group.size()<<" pairs="<<count<<" size="<<out.size()<<endl;return out;}
int main(int argc,char**argv){assert(argc==4);initfield();initorbits();initplanes();rel::prepare();auto cs=cores();int lo=stoi(argv[1]),hi=stoi(argv[2]),code=stoi(argv[3]);assert(lo>=0&&hi>lo&&hi<=(int)cs.size());auto u=bases_general(code);auto p=rel::decode(code);long long tt=0,vv=0,ii=0,ww=0;
 for(int i=lo;i<hi;i++){make_mask(cs[i]);if(i==lo)crosscheck(p,u.front());long long t=0,v=0,in=0,w=0;
 #pragma omp parallel reduction(+:t,v,in,w)
 {tested=visits=invalid=witness=0;
 #pragma omp for schedule(static)
 for(size_t j=0;j<u.size();j++)test(u[j],p,code,i);
 t+=tested;v+=visits;in+=invalid;w+=witness;}
 assert(t==(long long)u.size());tt+=t;vv+=v;ii+=in;ww+=w;
 if(i==lo||(i-lo+1)%10==0||i+1==hi)cout<<"PROGRESS "<<i<<" tested="<<tt<<" visits="<<vv<<" invalid="<<ii<<" witness="<<ww<<endl;}
 assert(tt==(hi-lo)*(long long)u.size());cout<<"TYPE "<<code<<" "<<lo<<" "<<hi<<" tested="<<tt<<" visits="<<vv<<" invalid="<<ii<<" witness="<<ww<<endl;cout<<"TOTAL "<<lo<<" "<<hi<<" tested="<<tt<<" visits="<<vv<<" invalid="<<ii<<" witness="<<ww<<endl;}
