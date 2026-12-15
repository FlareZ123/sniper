#!/usr/bin/env python3
"""Generate file-backed score / finite-anchor variants from the pinned packed sources."""
import argparse
from pathlib import Path

def replace_once(s,old,new):
    assert s.count(old)==1,old
    return s.replace(old,new)

def generate(src,dest):
    dest.mkdir(parents=True,exist_ok=True)
    s=(src/'parking_two_step_saturated_agent46.cpp').read_text()
    s=replace_once(s,'template<class T>using Layers=vector<vector<T>>;',r'''#ifdef DISK_SCORES
// Fresh unlinked files; reclaimable shared pages; unchanged exact arithmetic.
#include <sys/mman.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>
#include <new>
#ifndef DISK_THRESHOLD
#define DISK_THRESHOLD 1048576
#endif
template<class T>struct ScoreAlloc{
 using value_type=T;using is_always_equal=true_type;
 ScoreAlloc() noexcept=default;template<class U>ScoreAlloc(const ScoreAlloc<U>&) noexcept{}
 T* allocate(size_t n){if(n==0)return nullptr;size_t bytes=n*sizeof(T);if(bytes<DISK_THRESHOLD)return static_cast<T*>(::operator new(bytes));
  char name[]="/tmp/a46score-XXXXXX";int fd=mkstemp(name);if(fd<0)throw bad_alloc();unlink(name);if(ftruncate(fd,bytes)){close(fd);throw bad_alloc();}void*p=mmap(nullptr,bytes,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);close(fd);if(p==MAP_FAILED)throw bad_alloc();return static_cast<T*>(p);}
 void deallocate(T*p,size_t n)noexcept{if(!p)return;size_t bytes=n*sizeof(T);if(bytes<DISK_THRESHOLD)::operator delete(p);else{int rc=munmap(p,bytes);assert(rc==0);}}
 template<class U>bool operator==(const ScoreAlloc<U>&)const noexcept{return true;}template<class U>bool operator!=(const ScoreAlloc<U>&)const noexcept{return false;}
};
template<class T>using ScoreVec=vector<T,ScoreAlloc<T>>;
#else
template<class T>using ScoreVec=vector<T>;
#endif
template<class T>using Layers=vector<ScoreVec<T>>;''')
    s=replace_once(s,'vector<V> scratch[4];','ScoreVec<V> scratch[4];')
    s=replace_once(s,'vector<V>(sz,SENT).swap(scratch[j])','ScoreVec<V>(sz,SENT).swap(scratch[j])')
    (dest/'parking_two_step_saturated_agent46.cpp').write_text(s)
    mass=(src/'parking_exact_mass_agent46.cpp').read_text()
    (dest/'parking_exact_mass_agent46.cpp').write_text(mass)
    mass=replace_once(mass,'bool anchor=h>=6&&(h<=10||h%6==0||h==H);Rate rate;if(h==0||anchor)rate=stream_step<true>(v);','bool anchor=h>=7;Rate rate;if(h==0||anchor){I lo=min(abs(mn),abs(mx)),hi=max(abs(mn),abs(mx));rate.a=sgn>0?I(n-t)*(n-t)*lo:I(n)*n*hi;rate.b=sgn>0?hi:lo;rate.have=true;}')
    (dest/'parking_exact_mass_finite_agent46.cpp').write_text(mass)

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('source',type=Path);p.add_argument('destination',type=Path);a=p.parse_args();generate(a.source,a.destination)
