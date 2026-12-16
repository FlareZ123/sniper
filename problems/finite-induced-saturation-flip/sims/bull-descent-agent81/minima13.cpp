#define main enum_main
#include "enumdisk.cpp"
#undef main
#include <tuple>
struct Bits { uint64_t x[64]; void zero(){for(auto &u:x)u=0;} void ones(){for(auto &u:x)u=~uint64_t(0);} void add(const Bits &o){for(int i=0;i<64;i++)x[i]|=o.x[i];} void intersect(const Bits&o){for(int i=0;i<64;i++)x[i]&=o.x[i];} bool empty()const{uint64_t s=0;for(auto u:x)s|=u;return !s;} int count()const{int s=0;for(auto u:x)s+=__builtin_popcountll(u);return s;}};
struct Quad {U m;unsigned lowCount;std::array<int,4> v;Bits patterns[16];};
struct EQuad{int q,local;};
struct Filters{
 std::vector<Quad> quads;std::vector<EQuad> by[66];uint16_t valid[6][64]{};Test t13{13},t12{12};
 Filters(){for(int p=0;p<64;p++)for(int e=0;e<6;e++)if(p&(1<<e))for(int z=0;z<16;z++)if(t13.bull[(p^(1<<e))|(z<<6)]&&!t13.bull[p|(z<<6)])valid[e][p]|=1<<z;
 for(int a=0;a<12;a++)for(int b=a+1;b<12;b++)for(int c=b+1;c<12;c++)for(int d=c+1;d<12;d++){Quad q{};q.v={a,b,c,d};int i=0;for(int y=1;y<4;y++)for(int x=0;x<y;x++){q.m|=bit(q.v[x],q.v[y]);by[edgeidx(q.v[x],q.v[y])].push_back({(int)quads.size(),i++});}q.lowCount=__builtin_popcountll((uint64_t)q.m);int m=(1<<a)|(1<<b)|(1<<c)|(1<<d);for(int z=0;z<4096;z++){int p=_pext_u32(z,m);q.patterns[p].x[z/64]|=1ULL<<(z%64);}quads.push_back(q);}}
 bool oldSafe(U g,int e){return t12.ok(g^(U(1)<<e),t12.by[e]);}
 Bits forbid(U g,int e){Bits b;b.zero();for(auto p:by[e]){auto&q=quads[p.q];int mask=_pext_u64((uint64_t)g,(uint64_t)q.m)|(_pext_u64((uint64_t)(g>>64),(uint64_t)(q.m>>64))<<q.lowCount);uint16_t v=valid[p.local][mask];while(v){int z=__builtin_ctz(v);v&=v-1;b.add(q.patterns[z]);}}return b;}
 bool isMin(U h){if(!h)return false;U todo=h;while(todo){int e=(uint64_t)todo?__builtin_ctzll((uint64_t)todo):64+__builtin_ctzll((uint64_t)(todo>>64));todo&=todo-1;if(t13.ok(h^(U(1)<<e),t13.by[e]))return false;}return true;}
};
int main(int argc,char**argv){size_t start=argc>1?atoll(argv[1]):0,limit=argc>2?atoll(argv[2]):0;int k=argc>3?atoi(argv[3]):3;Filters f;std::ifstream in("/tmp/a81flip/bullfree-12.bin",std::ios::binary);assert(in);std::vector<U> par;U g;while(in.read((char*)&g,16))par.push_back(g);size_t end=limit?std::min(start+limit,par.size()):par.size();assert(start<end);auto now=std::chrono::steady_clock::now();unsigned long long masks=0,passed=0,valid=0,minraw=0,zero=0,filter=0;int nt=omp_get_max_threads();std::vector<std::unordered_set<U,Hash>> out(nt);
 #pragma omp parallel reduction(+:masks,passed,valid,minraw,zero,filter)
 {Canon can;auto&local=out[omp_get_thread_num()];
 #pragma omp for schedule(dynamic,128)
 for(size_t p=start;p<end;p++){
  U g=par[p];if(!g)continue;Bits allow;allow.ones();int found=0;U todo=g;while(todo&&found<k){int e=(uint64_t)todo?__builtin_ctzll((uint64_t)todo):64+__builtin_ctzll((uint64_t)(todo>>64));todo&=todo-1;if(!f.oldSafe(g,e))continue;found++;filter++;auto b=f.forbid(g,e);allow.intersect(b);if(allow.empty())break;}
  if(allow.empty()){zero++;continue;}passed++;
  for(int j=0;j<64;j++){uint64_t todo=allow.x[j];while(todo){int z=64*j+__builtin_ctzll(todo);todo&=todo-1;masks++;U h=g|(U(z)<<66);if(!f.t13.ok(h,f.t13.newv))continue;valid++;if(f.isMin(h)){minraw++;local.insert(can(h,13));}}}
  if((p-start)%1000000==0){
 #pragma omp critical
 std::cerr<<"progress p="<<p<<" elapsed="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-now).count()<<std::endl;}
 }
 }
 std::unordered_set<U,Hash> all;for(auto&v:out)for(U x:v)all.insert(x);std::vector<U> sort(all.begin(),all.end());std::sort(sort.begin(),sort.end());std::ofstream o("/tmp/a81flip/minima13-"+std::to_string(start)+"-"+std::to_string(end)+".bin",std::ios::binary);for(U x:sort)o.write((char*)&x,16);std::cerr<<"MINIMA13 start="<<start<<" end="<<end<<" masks="<<masks<<" valid="<<valid<<" raw-minima="<<minraw<<" classes="<<sort.size()<<" filter="<<filter<<" parents-pass="<<passed<<" parents-zero="<<zero<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-now).count()<<std::endl;
}
